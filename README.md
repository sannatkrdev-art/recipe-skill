# recipe

A free Claude Code skill that turns "make a landing page for my product" into a dark, cinematic product page
with a 3D hero. It gives Claude design rules, a tested starter scene and a screenshot check, so the page looks
like a lit product photo and not a web template.

## Same prompt, before and after

> Make a landing page for my Himalayan sparkling water brand called Tarn. I want a water bubble feel.

| Claude alone | Claude with this skill |
| --- | --- |
| ![Before](docs/before.jpg) | ![After](docs/after.jpg) |

TARN is a made-up demo brand. It is not a real product, and the prices and numbers on the demo page are invented.

## Honest notes first

- **The bottle is not made from nothing each time.** The skill ships ready 3D renders of one glass bottle
  (made in Blender for this skill). Claude recolours it, prints your brand name on it and builds the page
  around it. The bubbles, the pop-open benefit bubbles and the twisting cap are live 3D in the browser.
- **Best for bottled drinks.** Other products (jar, can, candle, cup, perfume) get a simpler live 3D shape that
  Claude draws from a profile. It looks good, but not as real as the bottle renders.
- **It does not model faces, animals, shoes, cars or other organic shapes.**
- **You need Claude Code**, which is a paid product. The skill itself is free.
- **Check the words before you publish.** Claude writes the copy, prices and numbers. Replace them with your real ones.
- A build takes a few minutes. In our two test runs they took about 3 and 3.5 minutes (see below).

## Install

```bash
git clone https://github.com/sannatkrdev-art/recipe-skill.git ~/.claude/skills/recipe
```

Then start a new Claude Code session. Nothing else to set up.

## Use

In Claude Code, say what you want in one line:

- "Make a landing page for my Himalayan sparkling water brand called Tarn. I want a water bubble feel."
- "Build a website for my cold brew coffee brand, Slow Hour. We sell it in glass bottles."
- "Design a launch page for my kombucha, three flavours, sold in packs of 12."

Claude writes one `index.html` and puts an `assets/` folder next to it. Open `index.html` in a browser. Scroll:
the bottle turns. Tap a bubble: it pops and shows a benefit. Tap the cap: it twists off with a sound.

To put the page online, upload `index.html` and the `assets/` folder together.

## What is inside

- `SKILL.md`: the recipe. A director pass (one idea, shot list, one act), a designer pass (type, colour, layout,
  honest claims), the build steps, a banned list of template habits, and the screenshot check.
- `scene-kit.html`: the starter page Claude adapts. Studio light, glass, bubbles, camera shots, the cap act,
  the shop sections (benefits, proof, offer, FAQ) and a built-in layout check.
- `assets/`: the ready bottle. 48 photoreal renders of the bottle turning (`plates.js`, `plates/`), the 3D
  model and cap (`bottle.glb`, `kit-assets.js`). About 5.8 MB.
- `shoot.sh`: takes screenshots of every section at desktop and phone size and makes one contact sheet. The
  page marks its own mistakes in red (text over the bottle, words outside the phone safe area, a clipped
  or broken headline, a name or print line too long for the glass), and Claude fixes them before it stops.

## Requirements

- Claude Code.
- Google Chrome or Chromium, for the screenshot check.
- ffmpeg, optional (only for the contact sheet).
- Internet when the page is open: three.js loads from the jsDelivr CDN and fonts from Google Fonts.
- Built and tested on macOS (Apple silicon). Linux should work, with slower screenshots; not tested. Windows is not tested.

## Test runs

Two fresh Claude runs, each given only this skill and one line of prompt:

| Prompt | Build time | Check |
| --- | --- | --- |
| Tarn sparkling water (the prompt above) | 2 min 52 s | Clean: no red or orange marks in any frame. Bottle turns, bubbles move, cap tap works, console clean. |
| Slow Hour cold brew coffee in glass bottles | 3 min 29 s | Clean after two fix rounds. This run found three gaps in the kit (coloured liquid, long name, broken headline word); they are fixed in this version. |

## Limits

- One bottle shape. You cannot change the bottle's shape, only the cap colour, the liquid colour and the print.
- Dark liquids (coffee, cola) come out very dark in the bottle. Claude may need a second try to get the colour right.
- The check does not catch everything. Text that sits over the bottle in a darkened section is not flagged, so look at the page on a phone before you publish.
- The close-up bubble shot is a fixed render. It stays neutral grey-black and does not take the brand colour much.
- The page folder is about 6 MB because of the bottle renders. They load after the first frame.
- The page needs WebGL. If WebGL is off, the text and shop sections still show, without the 3D.
- Sound plays only after a tap, and there is a mute button.

## Licence

- Code and text (`SKILL.md`, `scene-kit.html`, `shoot.sh`, this README): MIT, see [LICENSE](LICENSE).
- Everything in `assets/`: CC0 1.0, see [assets/LICENSE.txt](assets/LICENSE.txt). Use it in any project, no credit needed.
