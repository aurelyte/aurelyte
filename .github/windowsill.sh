#!/usr/bin/env bash
# Frame git-bonsai's wind loop in the sunset. The separate growth GIF stays untouched.
set -euo pipefail
im=magick
if ! command -v magick >/dev/null; then im=convert; fi

# The native scene is 600 x 180. Keep the adaptive tree crop clear of the CRT.
"$im" output/bonsai.gif -coalesce -filter point -resize '170x150>' \
  -gravity south -background none -extent 600x180+0-14 \
  null: assets/horizon.png -compose dstover -layers composite \
  -filter point -resize 200% -layers Optimize -loop 0 output/windowsill.gif
