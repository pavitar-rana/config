#!/bin/bash
# Moves the currently-focused window (the one AeroSpace just detected) to
# one workspace when only one display is connected, or another workspace
# when a second display is plugged in.
#
# Usage: route-by-monitor-count.sh <workspace-if-single> <workspace-if-dual>

set -euo pipefail

AEROSPACE=/opt/homebrew/bin/aerospace
single_ws="$1"
dual_ws="$2"

count=$("$AEROSPACE" list-monitors | wc -l | tr -d ' ')

if [ "$count" -ge 2 ]; then
  target="$dual_ws"
else
  target="$single_ws"
fi

"$AEROSPACE" move-node-to-workspace "$target"
"$AEROSPACE" workspace "$target"
