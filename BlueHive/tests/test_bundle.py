"""Static bundle checks. These do not replace running AutoHotkey on Windows."""
import configparser
import unittest
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PREFIX = "natro patch 07 12 2026/"


class BundleTests(unittest.TestCase):
    def test_archive_contains_exact_modified_files(self):
        paths = [*sorted((ROOT / "submacros").glob("*.ahk")), *sorted((ROOT / "Extensions").glob("*.ahk")), *sorted((ROOT / "lib").glob("*.ahk")), ROOT / "settings/statmonitor_theme.ini", ROOT / "Assets/bluehive/panel.bmp"]
        with zipfile.ZipFile(ROOT / "BlueHive-a-tester.zip") as archive:
            self.assertIsNone(archive.testzip())
            for path in paths:
                with self.subTest(path=path.name):
                    self.assertEqual(archive.read(PREFIX + path.relative_to(ROOT).as_posix()), path.read_bytes())

    def test_theme_and_owner_draw_hooks_exist(self):
        source = (ROOT / "submacros/natro_macro.ahk").read_text(encoding="utf-8")
        for token in ("OnMessage(0x2B, bh_DrawButton)", "bh_StyleButton(ctrl, MainGui.Hwnd)", "bh_StyleButton(ctrl, gui.Hwnd)", "bh_FilterSharedConfig(presetObj)", "bh_FilterSharedConfig(preset)"):
            self.assertIn(token, source)
        theme = configparser.ConfigParser()
        theme.read(ROOT / "settings/statmonitor_theme.ini", encoding="utf-8")
        self.assertEqual(theme["StatMonitorTheme"]["BackgroundMode"], "Gradient")

    def test_panel_bitmap_is_valid_size(self):
        import struct
        image = (ROOT / "Assets/bluehive/panel.bmp").read_bytes()
        self.assertEqual(image[:2], b"BM")
        self.assertEqual(struct.unpack_from("<ii", image, 18), (625, 363))
        self.assertEqual(struct.unpack_from("<I", image, 2)[0], len(image))


if __name__ == "__main__":
    unittest.main()
