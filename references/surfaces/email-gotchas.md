# Email gotchas — by topic

Detail behind `email.md`. Open only the section whose topic the work touches. Moved verbatim
from `web-gotchas.md` on 2026-11-20 (the first section); later sections added since. On
2026-12-23 `email.md` was brought under its 8 KB cap: its Style section and most of Structure
were demoted here, and the stories behind its core rules moved to "Why the core rules exist".

| Section | Open when |
|---|---|
| Merge values, captures, Gmail flip — the original notes | any email build or capture |
| Content from a spec sheet | copy swaps, sheet-driven mails |
| Simulator and capture traps | building fixtures, trusting a render |
| Style — what the user has accepted | a new mail or layout: CTA, hero, accent, tables, footer |
| Structure — the full skeleton | a new generator, or a client renders the frame wrong |
| Why the core rules exist | a core rule seems wrong; the full logo recipe |

## Merge values, captures, Gmail flip — the original notes
A template full of `{{credits}}` / `{{email}}` renders at the placeholder's length, not the real
one, and squeezed a side-by-side illustration to 24 px in the before-capture. Capture a filled
copy instead: a typical value and the longest plausible one ("10,000", a 45-character address).
Long addresses wrap wherever `break-word` lands, mid-domain ("…@ou / tlook.com"); ask the backend
in the MERGE FIELDS comment to insert `<wbr>` after "@" and before dots, and to format numbers with
a thousands separator. Headless Chrome's `--window-size` crops narrow viewports; Playwright from
any repo's `node_modules` gives true 320/390 captures (USELOG 2026-10-19).
Icons for an email from Figma: `download_assets` PNG exports bake the parent's fill in (a
grey square behind the gem); take the node's SVG / raw image and render a transparent PNG at 3x
with Playwright (`omitBackground`, loaded from a file page, not `setContent`, or file:// images
come out broken). Pre-mix the app's rgba fills to solid hex for Outlook (USELOG 2026-10-19).
White text on a background-image banner: `background-size:cover` crops the image differently at
each width, so measure the worst pixel over the whole text column of the image, not one spot; bake
a dark wash under the text into the PNG until it is >= 4.5:1. A short address needs the same
`<wbr>` contract as a long one, or it splits mid-domain on a 320 phone (USELOG 2026-10-19).
"Check forced light/dark" for a dark email means Gmail iOS full invert: it flips every colour
(inline and embedded CSS) but never images. Simulate it by flipping HSL lightness of every hex /
rgba in the file and wrapping the body as `<u></u><div class="body">`, then fix: surfaces, rims,
hairlines and gradient buttons as background-image tiles (8px PNGs; rims = a 1px wrapper whose
fill is an image), text inside `.gm-s/.gm-d` screen + difference wrappers (`u + .body`), no inset
shadows. Also capture with `<style>` stripped (inline font-family and gutters on every element) and
with images off (alt text styled). Keep "<body>" out of comments: it breaks such rewrites.
Measure overflow with `document.documentElement.scrollWidth` per width AND per mode: a number and
its unit in two table cells can never wrap, so "+10,000 added" pushed a 320 page to 326 px (366 px
with fallback fonts). Put them in one cell (number `nowrap`, unit may drop). Icon cells next to a
long title need a fixed width the title can't squeeze, or the circle turns into a pill.
Never put padding or margin on a `.gm-s` blend span: under inversion its black box shows as a white
bar. Put spacing in a separate spacer span outside the blend pair (USELOG 2026-10-19).
Confirmed on a real Gmail iOS dark send (19/10): image-locked surfaces stay dark and the blend pair
keeps white/grey text light (a touch greyer), but it can't keep a coloured text: Gmail flips its
lightness (bright green -> dark green) and the blend would turn it complementary. So in a dark email
keep text neutral and carry colour in images/icons. Gmail and iOS also auto-link an address or
number in their own blue, which Gmail then inverts to brown-orange: wrap such values in your own
`<a style="color:...;text-decoration:none">` and add `a[x-apple-data-detectors]{color:inherit!important}`.
The lightness-flip simulator matched the real device on all of this; trust it for colours too.
Better than defending a dark-only mail: ship light as the inline default and dark through
`@media (prefers-color-scheme: dark)` + `[data-ogsc]/[data-ogsb]` (class per dark colour). Gmail then
inverts the light theme into a usable dark one by itself. Design the light theme for that: cards a step
darker than the page (they invert lighter), a logo in a mid tone that reads on white and black, icons in
mid tones, the CTA label as an image (stretched gradient/rim backgrounds + fixed-size label PNG, so it
never shrinks on narrow screens like a whole-button image does), alt text coloured per theme.
Email images are cached by URL (Gmail's image proxy): give every changed image a new filename;
re-uploading under the same name kept the old logo in a real Gmail send (USELOG 2026-10-19).
A real screenshot (checkout, app screen) in a mass mail: a light blur the sender already applied
still read as the tester's address at 1x and will read better on retina. Replace every value with a
solid bar, cut the rows that don't carry the message (email, country), crop inside the screenshot's
own frame so the mail's rim is the only border, and keep the bottom inset equal to the sides. A white
raster glares in dark clients and Gmail won't swap images by theme: crop it short, and let it span
the column at <=340 so it doesn't sit a near-miss inside the card below (USELOG 2026-11-06).
A bright mid-tone fill (checkout green #3DD571) keeps its lightness under Gmail's flip while its dark
label flips to white: about 2:1. A button drawn in HTML needs a dark fill with a white label (#15803D),
which flips to light green + dark label. Ringing values in an HTML mock: a 2px coloured wrapper cell with a
theme class, like the rims, not a CSS border (no per-theme class for borders) (USELOG 2026-11-06).
Copy swaps in a mail set: a two-sentence headline with the second sentence accented needs a <br /> between
the sentences, or at 320 the accent starts mid-line ("…is / saved. Finish in / one step."); keep the first
sentence's last word joined with &nbsp;. After a swap, search every sheet sentence in the built HTML (strip tags):
the misses that remain must be design mappings only (badge, price card, link text, subject in the head) (USELOG 2026-11-16).
A tint fill (number dot #D9CFF8 on a #EEEEF1 card) flips to near-black on a near-black card: the numeral passes
but the dot vanishes. Measure the fill against its container after the flip too, and give Gmail a solid fill via
`u + .body .cls { … !important }` (light / dark themes untouched) (USELOG 2026-11-16).
A content sheet keeps copy in its design-note cells too (table rows, frame tags, card titles, badge wording,
"don't use X"): a copy swap reads every note cell, not only the Text rows. Missed once: the old tick table and
a "100% Rendered" tag shipped after the sheet had replaced them in the notes (USELOG 2026-11-16).
A logo that must flip with Gmail's inversion (black-led on light, white-led on Gmail dark): Gmail
recolours the cell behind an image but never the image, so split it into a background-image layer
(the coloured part, identical in both modes) under an `<img style="mix-blend-mode:difference">`
layer fitted per pixel against the page colour (#FFF light, #202124 Gmail iOS dark); show it only
under `u + .body`, keep the plain logo as the default so stripped-<style> clients fall back.
White can only reach #DFDEDB on #202124 this way (USELOG 2026-10-19).
Headless Chrome will not lay a page out under 500 px: `--window-size=420,…` or `320,…` silently
renders at 500 and crops, so an email "checked at 420" was really checked at 500 (`innerWidth` reports
500). Capture through a harness page — an `<iframe>` of the exact width inside a 500-wide window — and
crop the screenshot to that width; print `innerWidth`/`scrollWidth` into the capture to prove it.
A local email fixture is judgeable by `ui-critic`: serve the folder (`tools/ui-check/serve.js`) and
give it light / forced-dark / Gmail-flip pages plus the captures (2026-11-06).
At 320 an email table column is ~56 px: `word-break:break-word` splits values mid-word ("$9.99/w k").
Keep values ≤ ~8 characters and move units to a second, smaller line (amount over "per week").
A light tint behind a winning column flips to near-black under Gmail's lightness flip and the column
reads sunk: give its text a DARK accent in light (it flips to a light accent) and give it its own
dark-mode class so Apple Mail dark keeps the violet instead of a neutral grey (2026-11-06).
Two CTAs in one email at different container widths scale their image labels differently on a
narrow phone: inset the standalone CTA to the in-card CTA's exact width at every breakpoint.
Side-by-side media in an email (two frames + a fixed gutter) come out a few px unequal when the
columns size to their content (a label above one frame): put `table-layout:fixed` on that table and
give only the gutter a width, so the frames split the rest exactly. Text baked into a GIF shrinks with
the frame — at 320 a 240-px-wide GIF shows at ~0.53x, so bake labels at ≥ 16 px (2026-11-06).
Gmail's lightness flip turns a MID accent into a mid accent: #5B3FA8 became #7357C0 and black-on-it /
it-on-black measured 3.5–3.9:1 on badges, bands and small numerals. Pick the light-theme accent dark enough
(#43288F → flips to ~#8B70D7, 6.3:1) and re-measure contrast in the flip simulator, not just in light/dark
(2026-11-06, 8-mail flow). Text baked into images is a label like any other: at 320 a 760-px picture shows at
0.38x, so keep labels out of the picture and set them in HTML under it.
A swipe row of cards in an email (the app's "card" rows): one `white-space:nowrap` div with `overflow-x:auto` and
inline-block cards of a fixed width (~200 px) so the next card peeks as the cue. Wrap it in a
`table-layout:fixed; width:100%` table, or the nowrap row widens the whole mail past the screen. Keep it inside the
text column (`.px`-style classes force the page padding on phones, so a bleed doesn't hold) and give Outlook
desktop a grid in `<!--[if mso]>`. Blocks return no trailing spacer when the builder adds the gaps — a block
that ends in its own 40 px plus the builder's 40 px reads as 80 (2026-11-06; merged from `email.md` Build
"Shared blocks return no trailing spacer — the builder owns the gaps", 2026-12-23). A checkout drawn inside an email
(mock phone, screenshot) keeps its own button muted grey: a second coloured button competes with the mail's one CTA. Before a critic round, regenerate EVERY fixture variant (all
mails × light/dark/gmail) from the current build: re-shooting only the variants you looked at leaves stale dark
pages the critic will rightly fail (2026-11-06). Comparison-table column headers stay on one line (`white-space:nowrap`,
~11 px under 360): size the columns for the longest header, and narrow the label column instead (2026-11-06).
Merge fields come from the content owner's field list; when a block needs data the list lacks, say so
and ask — don't coin names and ship them in the template (2026-11-06).
An offer card in an email keeps three type tiers — labels (~12), body (~15), the prices — with badge, number dots
and summary head folded into those; a point that must stand out (renewal terms) gets weight and full-strength
colour, not its own tile, so the numbered list keeps one shell. A no-break space added to fix a headline wrap can
leave one word alone on a middle line at 320: re-measure every width after each `&nbsp;` change (2026-11-06).

## Content from a spec sheet
- **Email from a spec sheet: an empty design cell means no visual.** If a block's "Mô tả design" cell is blank, ship headline + text only — don't keep a picture/pills a shared block carries by default (P7 C2-D, 16/11). And build only the columns the sheet highlights when it marks a set; unhighlighted columns are repeats.
- **Email heading size follows the block's position, not the block.** A shared block that opens some mails (h1) must drop to section-head size when it sits after the hero — a second h1 in one mail reads as a new mail (Lensie P7 M2 offer hook, 16/11).
- **Email headings: glue only the 2-word phrase you must keep, never chain &nbsp;.** A helper that already turns the last space into &nbsp; (no lone last word) plus your own &nbsp;s can weld a whole title into one unbreakable run that overflows 320px. Glue "payment&nbsp;details", leave the other spaces, then look at 320 (Lensie P7, 16/11).

## Simulator and capture traps
- **Headless Chrome inherits the OS theme.** On a machine in dark mode, `prefers-color-scheme: dark`
  fires in the fixture meant to show light. Neutralise the query for the light and Gmail fixtures,
  force it (`@media all`) for the dark one.
- **What the inversion simulator must model:** Gmail pins the background *image* but still repaints
  the background *colour* under it (skip both and a white box appears behind a blended logo); and Gmail
  wraps the message so `u + .body` matches — without emulating the wrapper the sim reports logo bugs
  that aren't real. A v1 simulator that used `filter: invert(1) hue-rotate(180deg)` inverted
  background images, which no real engine does — never go back to it.
- **`u + .body` does not fire in the Gmail apps** (it does in the simulator). Anything gated on it
  stays hidden on a real phone: the Gmail logo variant must be visible by default. Treat every
  `u + .body` fix as unverified until a real send.
- **Porting a style from a sibling mail is not automatically an upgrade.** Measure what you copy as
  well as what you replace: a ported gradient CTA measured worse at rest (2.63:1 vs 3.09:1) and only
  won because its label is an image.
- **Real sends catch what all simulations miss** — a pinned gradient card with live dark text was
  found only on a real Gmail iOS send.

## Style — what the user has accepted
Demoted verbatim from `email.md` on 2026-12-23 (size cap; not `🔒`, not cited in the last 30
USELOG entries). The critic reads this section with `email.md`. Generalised from accepted mails.
- **One CTA**, full width at the foot. A long mail (> ~1,300 px) may repeat the *same* CTA right
  under its first block — never inside a card, never a second, different action.
- **Hero open on the page** (headline, picture, body); cards only for supporting blocks (a table,
  an offer summary). Hero → next block ≈ 28 px, not a double gap.
- **One accent colour.** Headlines get punch from size and plain words; one accented phrase at most.
- **Three type tiers per card** — labels (~12), body (~15), the key number. A point that must
  stand out (renewal terms) gets weight and full-strength colour, not its own tile.
- Heading size follows the block's **position**: a shared block that opens some mails as h1 drops
  to section-head size when it sits after the hero.
- Rows the app shows as swipe cards stay a swipe row (fixed-width inline-blocks, next card peeks).
- In a comparison table only the winning column is coloured; headers stay on one line.
- A checkout or app screen drawn inside a mail keeps its own buttons muted — the mail's CTA is
  the only coloured button.
- Footer verbatim from the owner's footer source; every link and address in your own `<a>`.

## Structure — the full skeleton
Demoted verbatim from `email.md` on 2026-12-23 (size cap). The project's newest shipped mail's
generator already carries these; `email.md` keeps the "every style inline" rule.
- XHTML transitional doctype; `x-apple-disable-message-reformatting`; `color-scheme` and
  `supported-color-schemes` = `light dark`; body class `body` (the Gmail wrapper hooks on it).
- One centred table, `width="100%" max-width:420–600px`, with an `<!--[if mso]>` fixed-width
  ghost table for Outlook desktop. Layout in tables; `role="presentation"` on every layout table.
- Why colour sits on the leaf, never inherited from a parent: an inheriting `<span>` has no
  `!important` rule of its own and anything recolours it.
- Preheader only when the content owner wrote one (hidden div, padded with `&#8199;`).
- No SVG (Gmail and Outlook strip it), no webfont you can't license or load — Inter/system stack
  with explicit fallbacks. Vector is the source; PNG @2–3x is the wire format.
- Phone rules under `@media only screen and (max-width:359px)` for the 320 case; design at 420.

## Why the core rules exist
Stories, examples and recipe detail moved out of `email.md` on 2026-12-23; the rule lines stay
there. Dates are given where the original note carries one (see the sections above).
- **Render, don't reason.** Most rounds lost on email were lost to reasoning about a client instead
  of rendering it. Every rule in `email.md` comes from a run that shipped a defect first.
- **Self-check: render and look.** A theme rewrite handed over on measurements alone came back with
  three defects visible in the first screenshot.
- **Start from the newest shipped mail — check versions.** The newest file on disk is not always
  the newest version, and an older copy re-imports bugs already fixed.
- **Generator shape:** head CSS, logo, card shell, CTA, footer as functions; each mail = a list of
  blocks. Dark class names follow the dark value: `tx0F0F0F`, `bg1C1C1F`.
- **Copy from the sheet:** the design-note cells hold table rows, tags, badge wording, "don't use
  X" (story: 2026-11-16 note above).
- **No build skill fits:** `building-landing-pages`, `impeccable` and `design-taste-frontend` all
  assume a browser.
- **Dark-only mails:** trying to stop Gmail from flipping a dark-only mail loses rounds; Gmail
  inverts a light theme into a usable dark one by itself.
- **Accent after the flip:** a mid violet `#5B3FA8` flipped to `#7357C0` and failed 3.5:1;
  `#43288F` flips to ~`#8B70D7`, 6.3:1 (2026-11-06).
- **Neutral live text:** Gmail turned a bright green text dark green (real send, 2026-10-19).
- **Auto-links:** Gmail-blue addresses and numbers invert to brown (2026-10-19).
- **Background-image rule:** Gmail pins the image but repaints the text over it — dark copy on a
  pinned dark card (found only on a real Gmail iOS send; see "Simulator and capture traps").
- **Image-only CTA:** a flat colour + live label measured 1.47:1 after Gmail's flip; a
  whole-button image shrinks on narrow screens.
- **Logo recipe (`.logo-gm`):** the ink half is fitted per pixel against the page colour (#FFF
  light, #202124 Gmail iOS dark); the coloured half is identical in both modes. A client without
  blend modes shows the ink half as-is — accept it. The `.logo-gm` variant serves a wordmark that
  must read on white and on Gmail's flipped page. A blend span with padding shows its black box
  as a white bar (2026-10-19).
- **Baked text:** a 760 px picture shows at 0.38x at 320 (2026-11-06).
- **Fixtures:** an un-neutralised "light" fixture renders dark on a dark-mode machine, quietly.
  Headless Chrome won't lay a page out under 500 px (see "Simulator and capture traps").
- **The simulator** has been wrong before, and each time a render or a real send corrected it.
