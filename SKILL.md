---
name: recipe
description: >-
  Design recipe for landing pages and product websites. Use it whenever the user asks to make, build, design or create a landing page, product page, launch page, homepage, one-page site or website for a product, drink, brand, gadget or object ("make a landing page for my sparkling water brand", "build a website for my candle company", "I need a launch page for X"), even if they do not say "3D" or name this skill. Produces one directed, cinematic index.html with a 3D hero object lit like a studio photograph (for bottled drinks: ready photoreal bottle renders that turn on scroll, live three.js bubbles and a cap that twists off), adapted from a tested starter scene (scene-kit.html), and checks it with real screenshots before finishing. Not for dashboards, web apps, blogs or multi-page sites.
---

# Recipe: a cinematic landing page with a 3D hero, in about 10 minutes

You are a film director, then a senior designer, then a builder. Work in that order.
Output: one `index.html` next to a copy of the kit's `assets/` folder. three.js from a CDN, fonts from Google Fonts, no build step.

Files in this skill's folder (the folder this SKILL.md is in): `scene-kit.html` (the starter page), `assets/` (the bottle
renders and the 3D cap; copy the whole folder, do not edit it), `shoot.sh` (the screenshot check; needs Google Chrome or
Chromium, and ffmpeg for the contact sheet).

**Start from `scene-kit.html` in this skill's folder. Copy it to `index.html` and copy the whole `assets/` folder
next to it.** For bottled drinks the bottle on screen is a photoreal Cycles render (real glass, real water,
condensation) that turns as the visitor scrolls (`assets/plates.js` + `assets/plates/`); bubbles, benefit bubbles,
the cap (a live 3D cap that really twists off), the brand print and the page stay live on top, moving every frame. Everything is embedded data, so `file://` works. Do not
write the 3D from scratch. The kit's studio light, glass, liquid surface, bubbles, condensation, bokeh, floor reflection,
camera shots and the tap-to-open act were tuned on real screenshots. One-shot WebGL usually comes out blank,
milky or flat. The kit does not.

The bar: on a phone, in one second, the page must look like a lit product photograph, not a web template.

## Step 0. Brief (1 minute, in the PLAN comment at the top of index.html)

- Subject: what is the thing, physically? What is it made of?
- Audience: who looks, and what do they want in 5 seconds?
- The one job of the page (buy, book, join, download). That is the primary button's words. Think like the owner
  selling it: what is sold (pack, size), for how much, how it arrives, why this one.
- Name: use the given name. If none, invent a short original one. Never use or imitate a real brand.

## Step 1. Director pass

1. **One idea.** One sentence every detail obeys, from how the subject really behaves ("everything rises",
   "slow drip", "warms up", "unfolds"). Not a mood word.
2. **Three feeling words.**
3. **Studio.** Pick the backdrop that makes the hero material read best:
   - Glass, liquid, metal, gloss: **near-black studio** (the kit default: `--bg #0A0C0F`, a cold grey light behind the
     object only, crystal-clear bubbles, one warm accent). This is the premium look: keep it unless the brief asks otherwise.
     Never a blue or teal gradient studio. Highlights and bright edges need near-black behind them.
   - Matte, paper, ceramic, fabric, food: dark still works; a light one may suit (the light set is in the kit's token comment).
   Never flat: the kit's backdrop is a gradient with a soft light behind the object, a vignette and a floor.
4. **Hero object.** One object. A drink sold in a bottle uses the kit's ready photoreal bottle as it is (do not
   reshape it). Anything else is a lathe (turned) shape made in code: jars, cans, cups, vases, candles, lamps,
   perfume. **For those, change the profile so it is this brand's object** (see Step 3).
   Faces, hands, animals, shoes, cars, organic things: do not model them. Show their material or effect, or make
   the hero typographic.
5. **Real behaviour.** Three true facts about how the material looks or moves. Use them in particles and copy.
6. **Place.** Where does it come from? Pick `CONFIG.place.kind`: `mountains` (layered ridges, snow, moonlit rims,
   mist), `horizon`, `haze` or `none`. Echo it in the copy and in one data point (altitude, source, depth).
7. **Shot list.** 5 shots, one per section, each a clearly different frame: heroic low angle, macro of the
   material, slow turn to the name with light sweeping across it, the act up close, the range line-up.
8. **One act.** One thing the visitor does to the object (open, light, pour, switch) with one short sound.
9. **Features.** 4 to 6 product facts the visitor pops open (see Step 3).
10. **First frame.** A finished poster at time zero: no loader, no fade from black, hero text visible.

## Step 2. Designer pass

**Type.** Two families only. Display face by the subject's character (all Google Fonts):
- Tall, poster: Sofia Sans Extra Condensed, Big Shoulders Display, Barlow Condensed, Anton
- Wide, loud: Unbounded, Syne, Archivo, Red Hat Display
- Soft, human: Bricolage Grotesque, Familjen Grotesk, Onest, Figtree
- Bookish: Fraunces, Newsreader, Gloock, Young Serif
- Text: Hanken Grotesk, Albert Sans, Schibsted Grotesk, Public Sans, Rethink Sans
Never Inter, Roboto, Arial, system-ui, Space Grotesk or Poppins as display. Display uppercase, big and confident.
Headlines: 2 to 3 lines, **10 characters or fewer per line**. The kit caps headline size by column width, so long
words shrink instead of clipping; never add `white-space:nowrap` or `overflow:hidden` to headlines.
Wide or bookish faces (Unbounded, Syne, Fraunces) need shorter words or a smaller `--h1`/`--h2`: the check flags a
word that breaks across two lines. The kit's sizes are tuned to its shots; a bigger headline means re-tuning the shots.

**Colour.** Take every colour from the subject's world and say where each came from. Fill the kit's tokens:
`--bg --bg-2` (studio: keep them near-black), `--glow` (the soft light behind the object: a cold grey, at most slightly
tinted toward the brand, never a bright colour), `--ink --ink-2`, `--line`, `--tint` (material),
`--accent` + `--on-accent`, `--edge`. (`--tint` colours the live glass, icons and floor light; the liquid inside the
rendered bottle is `CONFIG.liquid`.) **One bold accent**, used on the tappable part (it glows into the glass),
the primary button and the active dot. Nothing else. Check button text contrast (4.5:1).

**Layout.** 12 columns, text 5 columns on the side opposite the object, sides swap. Portrait switches on aspect
ratio. Phone safe area: all words inside x 9% to 86%, y 13% to 77%. Phone hero: big headline across the top,
the object about 70% of the frame height below and right of it, body and buttons in a narrow column beside it
(`--hero-col`, default 46vw: lower it if body text touches the object).

**Page = a shop that sells.** The kit's order: value proposition + one action (hero) → benefits (the bubbles) →
the material up close → proof (source story, a real "what is in it" table, how it is tested/bottled/packed) → the
act → the offer (packs with prices, subscribe-and-save, delivery note, the action again) → FAQ (3-4 real buyer
questions) → final call to action → footer. No fake testimonials, reviews, press logos or certification badges:
leave them out unless the brief gives real ones. Copy short and concrete: label 1-3 words, headline 2-6 words,
body 1-3 sentences, non-round numbers. Buttons say what happens ("Get the first case"). No exclamation marks, no
emoji. If the brand is invented, the footer says it is fictional and prices are not real. If the brand is the
user's real one but they gave no prices or figures, invent sensible ones, say in the footer that they are placeholders,
and list them for the user at the end so they can replace them.

**Honest claims only.** Allowed for drinks and food: what is in it and what is not (0 sugar, 0 calories, no
sweeteners), naturally present minerals with mg/l (invented figures only for a fictional brand), "hydrates like
still water", source and altitude, packaging facts (glass, recyclable). Never: medical or disease claims, "boosts
immunity", "detox", "cures", "burns fat", "clinically proven", or anything a regulator would ask you to prove.

## Step 3. Adapt the kit (the build)

`ADAPT` marks what to change. `[KIT]` blocks work as they are. Make small edits; do not rewrite blocks.

1. **Tokens + fonts** (CSS `:root`, the Google Fonts `<link>`, and `CONFIG.displayFamily`).
2. **Copy + sections.** Replace every placeholder word. Keep `data-shot`, `data-side`, `--h`, the `.ln` line
   wrappers, `.up`, and the `.rows` with one `data-tint` per variant (shot 4 lines up one object per row).
3. **The object.** Bottled drinks: keep `plates: true, model: 'bottle'`. The render is neutral; the page recolours its
   studio to `--glow`, the cap to `--accent`, tints the water per variant (`data-tint`) and prints `CONFIG.name` +
   `CONFIG.printLine` live on the turning glass. Only the front of the glass faces the camera, so keep the print short: the
   name one word (8 letters or fewer prints big; longer names shrink), `printLine` 18 characters or fewer ("SPARKLING WATER").
   A longer line is shrunk, then flagged by the check. A two-word name stays as given; it just prints smaller. In the
   line-up shot the kit turns every bottle's name to the camera. **A coloured drink** (coffee, tea, juice, cola): set
   `CONFIG.liquid` to its colour, or the bottle shows clear water. **A still drink:** cut `bubbles.streams` to 4 or fewer
   and slow the rates, make the act's sound a cap click instead of a hiss, and write benefits that fit it. The cap is the model's real 3D cap (from `kit-assets.js`), coloured
   `--accent`: the act twists it up the thread, then pops it. Do not edit the plates. Any other product: `plates: false,
   model: null` and give it its own lathe profile (`CONFIG.profile`, `[radius, y]`, base y = 0, about 3.2 tall, widest radius about
   0.52, first and last point radius 0). Change at least the shoulder and neck so it is not the kit's bottle.
   Then move `CONFIG.lid` to the new top, `CONFIG.liquidY` (liquid surface; `null` if empty or solid),
   `CONFIG.print.y` to a straight part of the body. Bubbles follow the profile by themselves. Tested jar: profile
   `[[0,0],[0.5,0],[0.55,0.1],[0.55,2.2],[0.5,2.35],[0.5,2.5],[0,2.5]]`, lid `{ y: 2.5, radius: 0.53, height: 0.22,
   glow: 0.35 }`, liquidY 2.25, print y 1.2, droplets yMax 2.1. Then fit every shot `band` to the new height.
4. **Material.** Glass + liquid = ONE transmissive `MeshPhysicalMaterial` per object (tint from `--tint`). For a
   solid object set `transmission: 0`, roughness 0.35 to 0.7 (metal: metalness 1, roughness 0.15 to 0.4), set
   `liquidY: null`, `droplets.count: 0`, `bubbles.streams: 0, wanderers: 0, cling: 0, collar: 0`.
   **Bubbles** are a `[KIT]` block (screen-facing bubble impostors with a clear centre, a thin silver rim, a dark lower
   crescent, one softbox highlight, soft focus by depth; streams from fixed sites that grow and speed up; a few big
   slow "wanderers"; bubbles clinging to the wall; a micro collar at the surface). Change only the numbers in
   `CONFIG.bubbles`. Never replace them with opaque spheres or a random particle cloud (that is the bead/foam look).
   "More bubble feel" = the macro shot, more or bigger wanderers, light and focus. **Not more bubbles**: the counts are
   capped (streams 40 x 32) and the default 18 x 22 is right for a clear drink. A rich or still drink: fewer streams,
   slower `rateMin/rateMax`.
5. **Shots** (`CONFIG.shots`): `band` (y range to frame), `f` (fraction of screen height it fills), `ax / ay`
   (where the band centre sits on screen), separate `d` (desktop) and `p` (portrait), `tilt` (negative = low,
   heroic), `yaw`, `env` (light rotation: a change between shots sweeps the highlights across the object while
   scrolling), `scrim` (0 to 1 darkening behind text: only for the macro shot or where the object must sit behind
   text). `ax > 0.5` puts the object right; match `data-side`.
6. **Benefit bubbles** (hero shot): fill `<dl id="features">` with 4 to 6 benefits a buyer cares about:
   `dt` = label, `dd` = a number or short fact, `data-line` = one sentence, `data-icon` = peak | crystal | zero |
   drop | glass | leaf | spark (the small 3D object that comes out of the burst). Each is a living crystal-clear 3D bubble (sharp rim, dark refraction band, specular dots); tap or
   Enter pops it (droplets, ring, pop sound, mute toggle in the nav), its icon and card spring out; it grows back. The list stays as real text for screen readers and when WebGL fails. Move bubbles only with
   `CONFIG.featureHomes` (`[x, y from top, depth, radius]` per orientation) so none covers words; the check flags it.
7. **Place layer** (`CONFIG.place`): for mountains tune `peakX` (where the range is highest: beside the object, not
   behind the text) and `snowLine`. Keep the kit's dark slate layers and muted cold snow (a bright range kills the
   near-black look); shift them only slightly toward the palette. Each shot has `place` 1 or 0 (0 sinks
   the range away, use it for the macro shot). With mountains the giant wordmark is off by default.
8. **One signature detail** (1 minute, your own for this brand): the act's motion and sound in `pop()` /
   `updateLid()` / `sfx()`, or a bubble tweak from the real behaviour (bigger slower wanderers for a rich drink, more
   wall bubbles for a just-poured glass), or a profile detail (a lip, a ridge, a punt). Only one.

**Glass rules already in the kit (do not break them):** exactly one transmissive material per object; nothing
transparent inside glass (bubbles, wordmark and liquid surface are opaque); the print on the glass is
`transparent: true` so it is not refracted twice; the canvas is opaque; the Fresnel edge (`--edge`,
`glass.edgeAmount`) is what makes the glass read. Custom shaders end with `#include <tonemapping_fragment>` and
`#include <colorspace_fragment>`. Never give `smoothstep` a first edge larger than the second.

## Step 4. Banned list

- Centred hero stack (badge, headline, subline, two equal buttons). Three equal feature cards. Icon tiles. Cards
  in cards. Logo rows, fake testimonials, round-number stats.
- Purple or blue-to-violet gradients, gradient text, glass-blur panels, glows and shadows on HTML, one 16px radius
  on everything. No decorative CSS gradients (the kit's text scrim is functional: keep it, add no others).
- One font for everything. An accent-coloured word in a headline. Tracked capital eyebrows. "01 / 02 / 03".
  Arrows on links. Emoji. "Elevate", "unlock", "seamless", "crafted", "journey", "premium", "Get started", "Learn more".
- Fade-up on every block, parallax text, bouncing scroll arrow, loader or spinner, fade from black.
- Endless spin, random particle clouds, orbit controls, wide-angle camera (keep fov 20 to 28), bloom on everything,
  a flat single-colour backdrop, default grey light.

## Step 5. Self-check with real screenshots (required)

You cannot see what you built. Take screenshots and look at them.

```sh
sh <this skill's folder>/shoot.sh index.html
```

It renders all 5 shots at 1440x900 and 1080x1920 on the real GPU (about 15 s), plus `act.png` (the act frozen
just after the cap comes off) and `feature.png` (a feature bubble mid-pop with its card), and writes `shots/sheet.png`. Each frame runs the page's own check: **red boxes and a red banner = text
over the object or a clipped headline; orange dashed boxes = words outside the phone safe area.** Open
`shots/sheet.png` with the Read tool, then any frame that looks wrong at full size. A tiny or black file means a
script error: re-read the code you changed.

Answer each in one word:
1. Canvas lit, frame one a finished poster, headline big and readable? Would a stranger on a phone stop for it?
   Does the hero say where it comes from (place layer) at a glance? Do the feature bubbles look alive (uneven,
   wobbling outline, bright rim, a highlight), not like flat rings?
2. Any red or orange boxes or a banner? (Fix with the shot's `p.f / p.ay / p.ax`: smaller `f` and bigger `ay`
   move the object down. Or shorten the copy. Or give that shot a `scrim`.)
3. Glass reads: bright edges, long highlights? Bubbles look like clear rings with a bright dot, in thin rising
   chains, not white beads or foam? (Milky glass: lower `glass.thickness`. Invisible: raise `glass.edgeAmount` or
   `studio.rim`. Bubbles too busy: fewer `streams`, not smaller ones.)
4. Five clearly different frames? Object swaps sides? `act.png` shows the burst?
5. The print on the glass: in the name shot and the line-up, is the whole name readable on every bottle and the small line
   inside the glass edges? (A red banner "PRINT LINE TOO LONG" or "BOTTLE NAME CUT" = shorten `CONFIG.printLine` or the name.)
6. `feature.png`: icon and card visible, card inside the safe area, value and line readable? `faq.png` and
   `order.png`: questions real, prices and the action clear? (These four are not on the sheet: open them one by one.
   Prices print with 2 decimals; put `data-decimals="0"` on the `.rows` element for whole rupees or yen.)
   Shots with a scrim are not checked for text over the object: look at those frames yourself.
7. Anything from the banned list? Search for `gradient(` outside `.scrim`, `box-shadow`, `blur(`, `Inter`,
   `OrbitControls`, `#000`, `purple`, `violet`.

Fix what failed, then **run `shoot.sh` again and look at the whole new sheet: all 10 frames, not only the one you
fixed** (a fix in one shot often breaks another). Repeat until there are no boxes. Then remove one weak thing.

## Time plan (10 minutes)

- 0:00 to 1:30. Steps 0 to 2 as the PLAN comment (under 25 lines). Copy the kit to `index.html`.
- 1:30 to 6:00. Step 3 in order: tokens and fonts, copy, the object (bottle: name, print line, liquid; other
  products: the brand's own profile + lid + liquid + print), shots,
  the signature detail.
- 6:00 to 7:00. `shoot.sh`, read `sheet.png` and `act.png`, answer the checks.
- 7:00 to 9:00. Fix, re-shoot all frames, look again. Repeat once more if there are still boxes.
- 9:00 to 10:00. Remove one weak thing. Final `shoot.sh` and a last look at the sheet. Stop.

If time is short, drop in this order: the sound, the variant tints, pointer parallax. Never drop: the dark
studio and its light, the first frame, the type system, the damped shots, the portrait layout, the final
screenshot check.
