"""Run with python tests/test_downloads.py from the repository root."""
import configparser
import hashlib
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
    def test_player_controls(self):
        players = [
            "OrchidSuite/Music/Music.ini",
            "custom/Home-1080p/OrchidSuite/Music/Music.ini",
            "custom/Studio-1080p/OrchidSuite/Music/Studio.ini",
        ]
        for path in players:
            with self.subTest(player=path):
                skin = parse(Path(path).read_bytes())
                area = skin["SeekArea"]
                for key in ("X", "W"):
                    self.assertEqual(area[key], skin["TrackBar"][key])
                for action, position in (("LeftMouseUp", "$MouseX:%$"),
                                         ("MouseScrollDown", "-5"),
                                         ("MouseScrollUp", "+5")):
                    self.assertIn("SetPosition " + position, area[action + "Action"])

    def test_custom_installers(self):
        for layout, name in (("Home", "AlignedHome"), ("Studio", "Studio")):
            root = Path("custom") / (layout + "-1080p")
            with ZipFile(root / ("OrchidSuite-" + name + "-1080p.rmskin")) as package:
                self.assertIsNone(package.testzip())
                self.assertEqual(parse(package.read("RMSKIN.ini"))["rmskin"]["MergeSkins"], "1")
                for path in (root / "OrchidSuite").rglob("*"):
                    if path.is_file() and path.suffix in (".ini", ".lua"):
                        self.assertEqual(package.read("Skins/" + path.relative_to(root).as_posix()),
                                         path.read_bytes())

    def test_studio_home_links_and_temps(self):
        root = Path("custom/Studio-1080p/OrchidSuite/Work")
        desk = parse((root / "Desk/Studio.ini").read_bytes())
        self.assertEqual(desk["ShortcutLauncher"]["LinkPrefix"], "HomeLink")
        for i in range(6):
            self.assertEqual(desk[f"Site{i}"]["Text"], f"#HomeLabel{i+1}#")
        system = parse((root / "System/Studio.ini").read_bytes())
        self.assertIn(r"#ROOTCONFIGPATH#Hardware\Sensors.ps1", system["Reader"]["Parameter"])
        self.assertTrue((root / "System" / system["Temperatures"]["ScriptFile"]).is_file())
        for key in ("CpuHeat", "GpuHeat"):
            self.assertEqual(system[key]["Meter"], "String")

    def test_installer(self):
        data = Path("downloads/OrchidSuite.rmskin").read_bytes()
        self.assertEqual(struct.unpack("<QB7s", data[-16:]), (len(data)-16, 0, b"RMSKIN\0"))
        with ZipFile(io.BytesIO(data)) as package, ZipFile("downloads/OrchidSuite.zip") as manual:
            self.assertIsNone(package.testzip())
            self.assertIsNone(manual.testzip())
            self.assertEqual(set(package.namelist()), {"Skins/" + p for p in manual.namelist()} | {"RMSKIN.ini"})
            for p in manual.namelist():
                self.assertTrue(p.startswith("OrchidSuite/"))
                # The published 2.2 archives pin the original MIT notice.
                if p == "OrchidSuite/LICENSE" and manual.read(p) != Path(p).read_bytes():
                    self.assertEqual(hashlib.sha256(manual.read(p)).hexdigest(),
                                     "dc28d4fcddd786ec0842900009e03610636eac31449e32a41e5bd70d232d4b78")
                else:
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
