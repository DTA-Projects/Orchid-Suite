"""Run with python tests/test_downloads.py from the repository root."""
import configparser
import io
from pathlib import Path
import struct
import unittest
from zipfile import ZipFile


def parse(data):
    config = configparser.RawConfigParser()
    config.read_string(data.decode("utf-16"))
    return config


class Downloads(unittest.TestCase):
    def test_installer(self):
        data = Path("downloads/OrchidSuite.rmskin").read_bytes()
        self.assertEqual(struct.unpack("<QB7s", data[-16:]), (len(data)-16, 0, b"RMSKIN\0"))
        with ZipFile(io.BytesIO(data)) as package, ZipFile("downloads/OrchidSuite.zip") as manual:
            self.assertIsNone(package.testzip())
            self.assertIsNone(manual.testzip())
            self.assertEqual(set(package.namelist()), {"Skins/" + p for p in manual.namelist()} | {"RMSKIN.ini"})
            for p in manual.namelist():
                self.assertTrue(p.startswith("OrchidSuite/"))
                self.assertEqual(manual.read(p), Path(p).read_bytes())
                self.assertEqual(package.read("Skins/" + p), manual.read(p))
            options = parse(package.read("RMSKIN.ini"))["rmskin"]
            self.assertEqual(options["Version"], "2.2")
            self.assertEqual(options["LoadType"], "Skin")
            self.assertEqual(options["Load"], r"OrchidSuite\Setup\Setup.ini")
            self.assertEqual(options["VariableFiles"].split("|"), [
                r"OrchidSuite\@Resources\Settings.inc", r"OrchidSuite\@Resources\Source.inc"])
            settings = parse(manual.read("OrchidSuite/@Resources/Settings.inc"))["Variables"]
            self.assertEqual(settings["SetupComplete"], "0")
            self.assertEqual(settings["WeatherOff"], "1")
            self.assertEqual(settings["NFLTeams"] + settings["CollegeTeams"], "")
            for key in ("CompactClock", "CompactDesk"):
                self.assertEqual(settings[key], "Inherit")
            for key in ("CompactMusic", "CompactMixer", "CompactHardware", "CompactLinks"):
                self.assertEqual(settings[key], "1")

    def test_controls(self):
        setup = parse(Path("OrchidSuite/Setup/Setup.ini").read_bytes())
        for i, title in enumerate(("Home", "Compact Home", "Compact Work", "Work"), 1):
            choice = setup[f"Choice{i}"]
            self.assertEqual(choice["Text"], title)
            self.assertIn(f"pick({i})", choice["LeftMouseUpAction"])
            self.assertEqual(choice["Group"], "Welcome")
            profile = setup[f"Profile{i}"]
            self.assertEqual(profile["Text"], title)
            self.assertIn(f"selectProfile({i})", profile["LeftMouseUpAction"])
            self.assertEqual(setup[f"Preview{i}"]["Hidden"], "1")
        settings = parse(Path("OrchidSuite/Settings/Settings.ini").read_bytes())
        for page in range(1, 5):
            boxes = []
            for key in settings.sections():
                m = settings[key]
                if "X" not in m or m.get("Group", f"Page{page}") != f"Page{page}":
                    continue
                x, y, w = (int(m[k]) for k in ("X", "Y", "W"))
                if m["Meter"] == "TextEdit":
                    w += 18
                if "Button" in m["MeterStyle"]:
                    x -= w // 2
                self.assertTrue(0 <= x and x+w <= 800 and 18 <= y <= 582, key)
                for left, center, width, label in boxes:
                    self.assertTrue(abs(y-center) >= 36 or x+w <= left or left+width <= x, (key, label))
                boxes.append((x, y, w, key))


if __name__ == "__main__":
    unittest.main()
