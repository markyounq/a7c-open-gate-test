#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Arcane Lantern <https://github.com/ArcaneLantern>
# macOS launcher pattern from the A7 III kit (slicey64). https://github.com/ArcaneLantern/a7c-open-gate-test
# A7C kit 1: checks the kit against a simulated camera and lists exactly what the real run would send.
# No camera needed; nothing is sent.
cd "$(dirname "$0")" || exit 1
PY="$PWD/.venv/bin/python"
K1="$PWD/../windows/tools/camera_tests/K1_readonly/c7_check.py"
if [ ! -x "$PY" ]; then echo "Python environment missing: run setup.command first."; read -r -p "Press Return to close. "; exit 1; fi
"$PY" -I -B "$K1" --selftest
echo
exec /bin/bash "$PWD/run.sh" --dry-run
