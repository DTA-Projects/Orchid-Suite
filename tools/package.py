"""Build Orchid Suite downloads from the committed Git tree, never the installed skins."""
import io
from pathlib import Path
import struct
import subprocess
import zipfile

FOLDER = "OrchidSuite"
VERSION = "2.1.1"


def archive(files):
    stream = io.BytesIO()
    with zipfile.ZipFile(stream, "w") as package:
        for name, content in sorted(files.items()):
            package.writestr(zipfile.ZipInfo(name), content, zipfile.ZIP_DEFLATED)
    return stream.getvalue()


def build(folder, files):
    resources = folder + "\\@Resources\\"
    load = folder + "\\Setup\\Setup.ini"
    preserve = [resources + name for name in ("Settings.inc", "Source.inc")]
    for name in [load, *preserve]:
        if name.replace("\\", "/") not in files:
            raise ValueError(f"Missing {name}")
    options = [
        "[rmskin]",
        "Name=Orchid Suite",
        "Author=DTA-Projects",
        "Version=" + VERSION,
        "MinimumRainmeter=5.0",
        "LoadType=Skin",
        "Load=" + load,
        "VariableFiles=" + "|".join(preserve),
        "",
    ]
    payload = {"Skins/" + name: data for name, data in files.items()}
    payload["RMSKIN.ini"] = b"\xff\xfe" + "\r\n".join(options).encode("utf-16le")
    body = archive(payload)
    # Rainmeter Library/DialogInstall.h, PackageFooter (normal package, no flags).
    footer = struct.pack("<QB7s", len(body), 0, b"RMSKIN\0")
    return {folder + ".zip": archive(files), folder + ".rmskin": body + footer}


def main():
    root = Path(__file__).resolve().parents[1]
    output = root / "downloads"
    output.mkdir(exist_ok=True)
    source = subprocess.check_output(
        ["git", "archive", "--format=zip", "HEAD", FOLDER], cwd=root
    )
    with zipfile.ZipFile(io.BytesIO(source)) as repo:
        folder = FOLDER
        files = {
            name: repo.read(name) for name in repo.namelist()
            if name.startswith(folder + "/") and not name.endswith("/")
        }
        for name, data in build(folder, files).items():
            (output / name).write_bytes(data)
            print(name)


if __name__ == "__main__":
    main()
