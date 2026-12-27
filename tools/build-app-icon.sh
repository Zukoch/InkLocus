#!/bin/bash
# SPDX-License-Identifier: AGPL-3.0-only
set -euo pipefail
cd "$(dirname "$0")/.."
destination="${1:-build/Hortus.app/Contents/Resources}"
icon_name="${2:-Hortus}"
case "$icon_name" in
  Hortus) plist="build/app-icon/Info.plist" ;;
  InkLocus) plist="build/app-icon/InkLocus-Info.plist" ;;
  *) echo "Unsupported app icon: $icon_name" >&2; exit 2 ;;
esac
mkdir -p "$destination" build/app-icon
if [[ "${3:-}" == "--classic" && "$icon_name" == "InkLocus" ]]; then
  # The classic ICNS is the checked-in Xcode export of the same original icon.
  # macOS 14/15 hosted runners cannot reliably execute the macOS 26 asset runtime.
  cp apps/macos/Resources/AppIcon/InkLocus.icns "$destination/InkLocus.icns"
  rm -f "$destination/Assets.car"
  test -s "$destination/InkLocus.icns"
  exit 0
elif [[ -n "${3:-}" ]]; then
  echo "Unsupported app icon option: $3" >&2
  exit 2
fi
xcrun actool "apps/macos/Resources/AppIcon/$icon_name.icon" \
  --compile "$destination" --platform macosx --minimum-deployment-target 26.0 \
  --app-icon "$icon_name" --output-partial-info-plist "$plist" \
  --warnings --errors --output-format human-readable-text
test -s "$destination/Assets.car"
test -s "$destination/$icon_name.icns"
