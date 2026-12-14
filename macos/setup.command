#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Arcane Lantern <https://github.com/ArcaneLantern>
# macOS launcher pattern from the A7 III kit (slicey64). https://github.com/ArcaneLantern/a7c-open-gate-test
# Creates macos/.venv with the packages the launchers need (pyusb, pycryptodomex, and libusb-package, which
# brings libusb itself, so no Homebrew is needed). Needs Python 3.10 or later.
cd "$(dirname "$0")" || exit 1
close() { echo; read -r -p "Press Return to close. "; exit "$1"; }
if ! python3 -c 'import sys; sys.exit(sys.version_info < (3, 10))' 2>/dev/null; then
  echo "Python 3.10 or later not found. Install it from python.org, or the Xcode Command Line Tools"
  echo "(run: xcode-select --install), then run this again."
  close 1
fi
python3 -m venv .venv || close 1
.venv/bin/python -m pip install --upgrade pip || close 1
.venv/bin/python -m pip install -r requirements.txt || close 1
echo
echo "Done. No Zadig driver is needed on macOS: check_readonly.command asks for your password instead."
echo "See README.md."
close 0
