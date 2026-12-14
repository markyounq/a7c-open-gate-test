#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Arcane Lantern <https://github.com/ArcaneLantern>
# macOS launcher pattern from the A7 III kit (slicey64). https://github.com/ArcaneLantern/a7c-open-gate-test
# Shared by the .command launchers: runs the Windows kit's c7_check.py with this folder's Python.
# macOS keeps its own mass-storage driver on the camera, and only root may take the camera over from it,
# so a live run (--go) goes through sudo. --dry-run, --selftest and --list send nothing and run without it.
cd "$(dirname "$0")" || exit 1
PY="$PWD/.venv/bin/python"
SCRIPT="$PWD/../windows/tools/camera_tests/K1_readonly/c7_check.py"
PRIVATE="$PWD/../windows/camera_private"
close() { echo; read -r -p "Press Return to close. "; exit "$1"; }
if [ ! -x "$PY" ]; then
  echo "Python environment missing: run setup.command first."
  close 1
fi
if [ ! -f "$SCRIPT" ]; then
  echo "Kit script missing: $SCRIPT"
  close 1
fi
case " $* " in
  *" --go "*) ;;
  *) "$PY" -I -B "$SCRIPT" "$@"; close $? ;;
esac
echo "macOS asks for your password: taking the camera over from its own USB driver needs admin rights."
# The session is saved as root; the same root shell gives it back afterwards. `trap : INT` keeps that shell
# alive through Ctrl+C (the child still stops), so the results are given back then too.
sudo /bin/bash -c 'trap : INT; private=$1; shift; "$@"; status=$?
  [ -d "$private" ] && chown -R "$SUDO_UID:$SUDO_GID" "$private"; exit $status' run "$PRIVATE" "$PY" -I -B "$SCRIPT" "$@"
close $?
