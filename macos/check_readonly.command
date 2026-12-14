#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-only
# Copyright (C) 2026 Arcane Lantern <https://github.com/ArcaneLantern>
# macOS launcher pattern from the A7 III kit (slicey64). https://github.com/ArcaneLantern/a7c-open-gate-test
# A7C (firmware 2.03) kit 1: read-only service-mode check. Confirms the camera runs the 2.03 software this work is based on.
# READ-ONLY: nothing in the camera's memory, settings or files is changed, except the temporary /tmp/jiritsu
# mount this kit already uses on Windows when that folder is missing. Extra options are passed on.
cd "$(dirname "$0")" || exit 1
read -r -p "Firmware version shown in the camera's menu (Setup, Version), e.g. 2.03: " FWV
echo "The results go to windows/camera_private (newest folder). Zip that folder and send it back."
exec /bin/bash "$PWD/run.sh" --go --firmware-shown "$FWV" "$@"
