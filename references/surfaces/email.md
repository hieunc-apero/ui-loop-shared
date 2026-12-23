# Surface: HTML email (marketing, retention, transactional)

An email is not a web page: a dozen engines strip CSS, ignore media queries, block images,
auto-link text and — the expensive one — **recolour the mail for dark mode on their own**.
Render a client; never reason about it.

## Gotchas — open `email-gotchas.md` at the section the work touches

| Section | Open when |
|---|---|
| Style — what the user has accepted | a new mail or layout: CTA, hero, accent, tables, footer |
| Structure — the full skeleton | a new generator, or a client renders the frame wrong |
| Why the core rules exist | a rule here seems wrong; logo recipe |
| Merge values, captures, Gmail flip — the original notes | icons, banners, overflow, blend pairs |
| Content from a spec sheet | copy swaps, design cells, `&nbsp;` |
| Simulator and capture traps | fixtures, trusting a render or `u + .body` |

## Build

No build skill fits email (web ones assume a browser); `impeccable` only for copy and
hierarchy judgement, never for markup.

- **Start from the project's newest shipped mail, not from scratch.** Find every copy of the
  reference mail, compare version lines, read its changelog.
- **Build from a script, fix in the script** (one generator; each mail = a list of blocks).
  Hand-fixes to the generated HTML are wiped by the next run.
- **Restyling is not permission to cut content.** Port the shell, keep every element unless the
  user says otherwise; if it looks wrong at the new density, say so and let them cut it.
- **Copy comes from the content owner's sheet, verbatim** — the design-note cells too, not only
  the Text rows. An empty design cell means no visual. After every copy swap, search every sheet
  sentence in the built HTML with tags stripped; the remaining misses must be design mappings only.
- **Merge fields come from the owner's field list. Never coin one.** A block that needs data the
  list lacks → ask. Ask the backend (in a MERGE FIELDS comment) for `<wbr>` after "@" and before
  dots in addresses and thousands separators in numbers.

## Structure

The newest shipped mail's generator carries the skeleton (doctype, `color-scheme`, body class
`body`, Outlook ghost table, no SVG, 320 query) — full list: gotchas "Structure". Every run:
- **Every style inline**, on every element that shows text — font-family, size, colour, padding.
  `<style>` is a progressive layer (phone tweaks, dark classes) that some clients strip; the mail
  must read with it gone. Colour sits on the leaf that carries the text, never inherited.

## Dark mode — the part that breaks 🔒

| Client | What it does | How you control it |
|---|---|---|
| Apple Mail, iOS Mail, Outlook.com, some Androids | honours `@media (prefers-color-scheme: dark)` / `[data-ogsc]` `[data-ogsb]` | your own dark theme, via classes |
| **Gmail apps (iOS/Android)** | ignores your dark CSS and **flips the lightness of every CSS colour** (inline and embedded; hue and saturation kept) — background, text, border. **Never touches images**, `<img>` or `background-image` (raster *or* gradient) | design the light theme so its flip is good; pin what must not flip with images |
| Gmail web, Outlook desktop | mostly leave the light mail alone | nothing |

**Architecture: light inline, real dark through classes.** Inline styles and `bgcolor` carry the
light value; the element's class is named after its dark value (`tx0F0F0F`) and the
media query + `[data-ogsc]/[data-ogsb]` supply it; Gmail flips the light theme into its dark.
Never build a dark-only mail and try to stop Gmail.

**Design the light theme for the flip:**
- Cards a step darker than the page (they invert a step lighter). Hairlines and rims as real fills.
- **Accent dark enough to flip light**: measure contrast *after* the flip, not just in light/dark.
- **Keep live text neutral.** Gmail flips a coloured text's lightness; colour that must survive
  goes in images and icons.
- A tint fill flips to near-black on a near-black card and vanishes: give Gmail a solid fill via
  `u + .body .cls { … !important }`.
- A bright mid-tone fill keeps its lightness while its dark label flips white (~2:1): an HTML
  button needs a dark fill with a white label.
- Auto-linked addresses/numbers: wrap them in your own
  `<a style="color:…;text-decoration:none">`; add `a[x-apple-data-detectors]{color:inherit!important}`.

**The background-image rule 🔒** — an element may carry a `background-image` only if everything
on top of it is also an image. Gmail pins the image but repaints the text over it. Live text sits
on a flat `bgcolor`.

**Elements that must not flip** are built from images:
- **CTA**: gradient and 1 px rim as stretched background images, the **label as a fixed-size
  PNG**, never a whole-button image. Two CTAs at different container widths: inset them to the
  same width so their labels scale alike.
- **QR / code plates** stay white in every theme — a re-tinted QR doesn't scan.
- Surfaces that must stay dark in a dark-designed mail: 8 px PNG tiles as background images.

**The logo 🔒** — three variants, one visible at a time; never live text, never SVG:
- `.logo-gm` **visible by default, not gated by any selector** (`u + .body` does *not* fire in
  the Gmail apps): coloured half as the cell's `background-image` under an
  `<img style="mix-blend-mode:difference">` ink half; `mso-hide:all`. Recipe: gotchas "Why…".
- `.logo-light` in `<!--[if mso]>`, Outlook desktop only; `.logo-dark` swapped in by the dark
  media query and `[data-ogsc]`, which also hide `.logo-gm`.
- Blend pairs (`.gm-s` screen + `.gm-d` difference): no padding or margin on the blend span.

**Images:** cached by URL in Gmail's proxy — every changed image gets a **new filename**, never a
re-upload under the old name. Text baked into a picture shrinks with it: keep labels in HTML, or
bake them ≥ 16 px at 320. A white screenshot glares in dark clients and Gmail won't swap it —
crop it short. Real screenshots in a mass mail: replace every personal value with solid bars.

## Self-check (before a critic round)

Render and look, every time — measurements alone are not a hand-off.

1. **Fixtures per mode**, generated from the current build (all of them, every round):
   - `light` — dark media query neutralised (`@media not all`, `[data-og*]` renamed);
   - `dark` — forced on (`@media all`);
   - `gmail` — light fixture + `tools/email-shots/sim-invert.js` injected (lightness flip, images
     pinned, the `<u></u><div class="body">` wrapper Gmail adds).
   Always neutralise: headless Chrome inherits the OS theme.
2. **Widths 420 and 320** through an `<iframe>` harness (`tools/email-shots/shots.js`) —
   headless Chrome silently crops under 500 px.
3. **Real merge values**, typical and longest plausible (a 45-character address, "10,000").
4. Per width × mode: `document.documentElement.scrollWidth` ≤ width; contrast of **every
   (text, ground) pair in all three modes**, the same class on each ground it sits on
   (body ≥ 4.5, large ≥ 3); the simulator's `__simStats.strandedText` empty.
5. `<style>` stripped (inline fallbacks hold) and images off (alt text styled per theme — font,
   size, colour — layout intact; merged from the Images rule).
6. Assets reachable at their production URLs (HTTP 200), no test hosts left.

The simulator is a model; a render or a real send overrules it. Hand-off names what was only
simulated; a real send to Gmail iOS dark + Apple Mail is the last check before anything goes out.

## Capture for the critic

Serve the fixtures folder (`tools/ui-check/serve.js`) and pass, per mail, the light / dark /
gmail pages at 420 and 320 plus the PNGs. Brief `Surface: email`, the content sheet columns the
mail implements, and the merge values used. The critic reads `references/critic/modes.md` →
`email`, and the Style section of `email-gotchas.md`.
