#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Arcane Lantern <https://github.com/ArcaneLantern>
# macOS launcher pattern from the A7 III kit (slicey64). https://github.com/ArcaneLantern/a7c-open-gate-test
# A7C kit 1: shows which Sony USB devices macOS and libusb can see. Sends nothing to any device.
cd "$(dirname "$0")" || exit 1
exec /bin/bash "$PWD/run.sh" --list
