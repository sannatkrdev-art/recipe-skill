#!/bin/sh
# shoot.sh <page.html> [out-dir] [shot count]
# Red/orange boxes + a red banner in a frame = text over the object, outside the phone safe area, or clipped. Fix those.
# Screenshots every shot at 1440x900 and 1080x1920 with headless Chrome (real GPU WebGL on a Mac),
# using the page's ?shot=N hook. Then makes sheet.png (needs ffmpeg; skipped if missing).
# A blank or black canvas = a broken page. Look at the images; do not trust the code.
# The photoreal bottle frames load lazily; the 9 s budget lets them arrive before each screenshot.
PAGE="$(cd "$(dirname "$1")" && pwd)/$(basename "$1")"
OUT="${2:-$(dirname "$PAGE")/shots}"
N="${3:-5}"
mkdir -p "$OUT"
CH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
[ -x "$CH" ] || CH="$(command -v google-chrome || command -v chromium || command -v chromium-browser)"
GPU="--use-angle=metal --enable-gpu --ignore-gpu-blocklist"
[ "$(uname)" = "Darwin" ] || GPU="--enable-unsafe-swiftshader --use-angle=swiftshader"
i=0
while [ $i -lt "$N" ]; do
  for S in "desktop 1440,900" "portrait 1080,1920"; do
    set -- $S
    "$CH" --headless $GPU --hide-scrollbars --window-size="$2" --virtual-time-budget=9000 \
      --screenshot="$OUT/$1-$i.png" "file://$PAGE?shot=$i&check" >/dev/null 2>&1
    SIZE=$(wc -c < "$OUT/$1-$i.png" 2>/dev/null || echo 0)
    [ "$SIZE" -lt 40000 ] && echo "WARNING $1-$i.png is only $SIZE bytes: probably blank. Check the console." || echo "$OUT/$1-$i.png"
  done
  i=$((i + 1))
done
# the act, frozen 0.6 s in (after the twist, mid-pop) (shot 3 = ACT_SHOT in the kit)
"$CH" --headless $GPU --hide-scrollbars --window-size=1080,1920 --virtual-time-budget=9000 \
  --screenshot="$OUT/act.png" "file://$PAGE?shot=3&pop=0.6" >/dev/null 2>&1 && echo "$OUT/act.png"
# a feature bubble frozen 0.2 s after its pop, card springing out (hero shot, phone size)
"$CH" --headless $GPU --hide-scrollbars --window-size=1080,1920 --virtual-time-budget=9000 \
  --screenshot="$OUT/feature.png" "file://$PAGE?shot=0&fpop=1&ft=0.6" >/dev/null 2>&1 && echo "$OUT/feature.png"
# the plain sections after the shots: FAQ and the final call to action
for SEC in faq order; do
  "$CH" --headless $GPU --hide-scrollbars --window-size=1080,1920 --virtual-time-budget=9000 \
    --screenshot="$OUT/$SEC.png" "file://$PAGE?sec=$SEC" >/dev/null 2>&1 && echo "$OUT/$SEC.png"
done
if command -v ffmpeg >/dev/null 2>&1; then
  # sheet: desktop shots in the top row, portrait shots below
  ARGS=""; F=""; D=""; P=""; j=0
  while [ $j -lt "$N" ]; do
    ARGS="$ARGS -i $OUT/desktop-$j.png -i $OUT/portrait-$j.png"
    F="$F[$((j*2))]scale=576:360[d$j];[$((j*2+1))]scale=405:720[p$j];"; D="$D[d$j]"; P="$P[p$j]"; j=$((j+1))
  done
  ffmpeg -y -loglevel error $ARGS -filter_complex "${F}${D}hstack=$N[top];${P}hstack=$N,pad=$((N*576)):720:0:0:0xE0E0E0[bot];[top][bot]vstack" "$OUT/sheet.png" \
    && echo "$OUT/sheet.png (all shots in one image: look at this first)"
fi
