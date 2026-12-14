"""The macOS launchers only start the existing read-only kit. No kit 2 script is wired up."""
import unittest
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
MACOS = ROOT / "macos"


class MacosLauncherTests(unittest.TestCase):
    def test_launchers_exist_and_name_only_the_readonly_kit(self):
        names = [
            "requirements.txt",
            "setup.command",
            "run.sh",
            "selftest.command",
            "list_devices.command",
            "check_readonly.command",
        ]
        for name in names:
            path = MACOS / name
            self.assertTrue(path.is_file(), name)
            text = path.read_text(encoding="utf-8")
            self.assertNotIn("\r\n", text, name)
            if name != "requirements.txt":
                self.assertTrue(text.startswith("#!/bin/bash\n"), name)
        req = (MACOS / "requirements.txt").read_text(encoding="utf-8")
        self.assertIn("-r ../windows/requirements.txt", req)
        self.assertIn("libusb-package==1.0.30.1", req)
        run = (MACOS / "run.sh").read_text(encoding="utf-8")
        self.assertIn("K1_readonly/c7_check.py", run)
        self.assertNotIn("K2_open_gate", run)
        self.assertNotIn("m3og.py", run)
        self.assertNotIn("m3_check.py", run)
        check = (MACOS / "check_readonly.command").read_text(encoding="utf-8")
        self.assertIn("--go", check)
        self.assertIn("2.03", check)
        self.assertIn('run.sh', check)
        readme = (ROOT / "README.md").read_text(encoding="utf-8")
        self.assertNotIn("macOS is not supported", readme)
        self.assertIn("macos/check_readonly.command", readme)
        self.assertIn("Not an A7 III patch", readme)
