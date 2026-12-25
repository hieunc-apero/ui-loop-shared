# Changelog

History of the shared `ui-loop` engine (SKILL.md, `references/`, `agents/`, `setup/`). One entry
per change to the instructions. Not a log of projects — each user's runs are in their own
`~/.ui-loop/USELOG.md`. What was inherited, and from where: [docs/lineage.md](docs/lineage.md).

Entries before v0.22 come from the single-user repo (now the maintainer's private data repo): paths like `knowledge/taste/…`, `USELOG.md` and `evals/2026-…` in them
refer to that repo.

Every entry says **Changed**, **Why**, and — once evals exist — the **score** before and
after, so the history shows whether a change helped rather than only that it happened.

## Clickable prototypes: click every button in every state first — 2026-12-25
**Changed:** `references/surfaces/web-gotchas.md` — new line: a script clicks each button in each state and looks for dead clicks and leaked raw values before round 1.
**Why:** a generated wireframe passed ui-check with 0 block, then failed two critic rounds on dead buttons, two versions of one dialog and a printed `false`.
**Score:** not covered by the evals.

## ui-check server: byte ranges — 2026-12-25
**Changed:** `tools/ui-check/serve.js` streams files and answers Range requests (206/416).
**Why:** on a page with looping videos the checker never reached network idle and the tab crashed; with ranges the same page finishes in seconds (USELOG 2026-12-25).
**Rules updated:** none. Not evaluated.

## Figma motion traps — 2026-12-24
**Changed:** `references/surfaces/figma-gotchas.md`: new section "Motion timelines" (effects reassignment drops keyframes, path trim needs an open path, resting state ≠ t=0, loop + reveal split with a measured seam, even speed round a rim, scale-safe glass tint, shaders missing from video export); indexed in `figma.md`.
**Why:** an animated waiting screen lost its blur keyframes after a static tweak, and its first build was one fixed timeline although the wait has no known length (USELOG 2026-12-24).
**Rules updated:** the two files above; no rule deleted. Not evaluated.

## Prompt audit: one-user details out, three files back under their caps — 2026-12-23
**Changed:** `agents/ui-critic.md`: the report's word ceilings (~600/~400/~250) replaced by "only what the builder needs to act on"; a project's card names removed from the "distinct" eval example. `references/loop/critic-round.md`: one user's quote and four project names removed (USELOG dates kept); the Slides-deck tricks moved to `web-gotchas.md` → "Slide decks and pages behind a sign-in", one pointer line left. `references/loop/retro.md`: the history note on `Cost:` replaced by what it is for. `SKILL.md` description: the list of Vietnamese trigger phrases replaced by the intents they stand for, in any language. `references/surfaces/figma.md` 13.0 → 6.5 KB and `email.md` 10.7 → 7.9 KB: duplicates merged, stories moved, unprotected rules demoted to `figma-gotchas.md` / `email-gotchas.md`, each reachable from a new "Gotchas" index table; email's Style rules now live in `email-gotchas.md` → "Style", which the critic's `email` mode reads (`references/critic/modes.md`).
**Why:** a prompt audit found the shared engine breaking its own rules — one user's words and project names in files every run reads (retro.md, "no names, quotes or paths of one user"), and two surface files over the 8 KB cap — plus a numeric word ceiling of the kind current models follow too literally, cutting evidence.
**Rules updated:** the files above; no rule deleted.

## Run time required, daily summary across repos — 2026-12-22
**Changed:** `references/loop/retro.md`: every USELOG entry's `Cost:` line now starts with the run's wall time in minutes (request to hand-off); the USELOG template says so. `tools/daily-summary.sh` (new): what changed on a day across the engine, the data folder and every repo listed in `~/.ui-loop/repos.txt` — commits with time, files touched, ui-loop runs of the day; `--save` appends it to `~/.ui-loop/daily/<YYYY-MM>.md`.
**Why:** an operations review asked whether each workflow's run time is recorded and how to tell what changed in a day; only 18% of usage entries had a time, and the day's changes were spread over four git logs.

## Secrets stay off git and out of chat — 2026-12-22
**Changed:** `tools/secret-scan.sh` (new): blocks a commit whose added lines hold a Figma, GitHub, Anthropic, OpenAI, AWS, Slack, Discord or Google key, a webhook URL or a private key, and prints `<KEY>` in place of the match; `--all` scans every tracked file. `setup/install.sh` writes it as the pre-commit hook of both the engine repo and the data repo. `docs/security.md` (new): three data classes (public / private / secret) and where each may go, keys in user environment variables only, who may change what, and the revoke-and-rotate steps when a key leaks or someone leaves.
**Why:** L3 criterion A8 (security and data control) scored 3: a working Figma token was only kept in chat transcripts and reused from there, with no filter before data left the machine and no revoke procedure.

## v4.0 closed, v5.0 set — 2026-12-22
**Changed:** `docs/versions.md`: v4.0 closed with its result table (0 of 4 goals met: alignment share 5.4% vs < 5%, coverage 83% vs ≥ 85%, `--update-skills` not built, three core files over their caps — `taste.md` ~9× its cap). v5.0 due 31/01/2027 with four goals: size-check clean, funnel asset step automated (Figma AI props), `--update-skills` (carried), event-triggered runs logged with `Trigger:`. `VERSION` 5.0; tags `v4.0` on both repos. `setup/check.sh` now flags a version past its deadline.
**Why:** v4.0's deadline (14/11) passed five weeks unnoticed while 87 engine commits landed with no version to belong to; the user asked why ui-loop "no longer splits into versions".

## 2026-12-15 — figma/flow: connector router traps, decision chip for multi-outcome screens

**Changed:** `references/surfaces/figma-gotchas.md` +1 item (cross-section connector clones, elbow stub inside frames, `position` endpoints with no stub); `references/surfaces/flow.md` +1 line (decision chip + arrows land on title labels, ≥ 200 px gutter for labelled arrows).
**Why:** a large flow run spent 3 of 4 critic rounds on arrows only: notes under branching screens crossed, labels wider than a 127 px gap, a return arrow riding a frame edge, then running inside the frame.
**Rules updated:** figma-gotchas.md, flow.md (above).

## 2026-12-11 — figma: bound paints keep their placeholder colour

**Changed:** `references/surfaces/figma.md` +1 line: give `setBoundVariableForPaint` the variable's real colour as the base paint; zoom-check bound strokes.
**Why:** a variants run: two arrow rings bound to a light hairline rendered black, costing a verify round.
**Rules updated:** figma.md (above); project rules in the user's data folder.

## 2026-12-11 — figma: Figma AI images land on the first page

**Changed:** `references/surfaces/figma.md` +4 lines: `generate_image` frames appear on the file's first page; download, key the white background locally, upload the cut-out to the working page, delete the raw frame.
**Why:** a reskin run generated 3D props; the raw frames were found on another page and had to be cleaned up (rounds 5 → 0 blockers).
**Rules updated:** figma.md (above); a new project rule file in the user's data folder.

## 2026-12-10 — figma: porting phone store screenshots to tablet

**Changed:** `references/surfaces/figma.md` +5 lines: re-place each overlay against the tablet crop; `rescale()` works on text with an unloadable font.
**Why:** a phone→tablet screenshot port kept overlays at the phone anchors; the critic blocked 3 faces covered (rounds 3 → 2 → 0).
**Rules updated:** figma.md (above); taste none (no user reaction yet).

## 2026-12-04 — web-gotchas: cqw on the container's own padding/gap

**Changed:** `references/surfaces/web-gotchas.md` +2 lines to the existing cqw-on-container gotcha: padding and gap too, not only height.
**Why:** a landing's step panel got viewport-sized padding at desktop and its tickets overflowed; caught by the builder's capture, cost one re-capture.
**Rules updated:** web-gotchas.md (sharpened). Lane: medium. Cost: ~40 min run.

## 2026-11-20 — figma-gotchas: vectorPaths commands, silent missing icons

**Changed:** `references/surfaces/figma-gotchas.md` +2 lines: vectorPaths only accepts M/L/C/Q/Z (H/V throws and rolls back the call); an icon map lookup must throw on an unknown key (a CTA rendered with an empty icon slot).
**Why:** both cost a retry or a critic finding in a 62-frame competitor redesign.
**Rules updated:** figma-gotchas.md (+2). Lane: large. Cost: ~2 h run.

## 2026-11-20 — retro: a project family's blueprint is updated by every run

**Changed:** `references/loop/retro.md` "Where each lesson goes" — new row: lessons about a family of projects sharing one blueprint (listed in `projects.md`) also go into that blueprint's right part (shell/step, recurring error with its count, element range, default addition tagged `[concept]`/`[gu]`), every run, unasked. `references/surfaces/funnel.md`: start a funnel family from its blueprint; recurring cross-funnel checks in the critic section; fork/reskin, motion/media and personal-data bullets moved to the new `funnel-gotchas.md` with three probes (cropped shadow, decor over content, reveal timing).
**Why:** mining one user's ~15 funnel sessions (USELOG 2026-11-20) found the same corrections repeated across funnels — cropped shadows about 16 times over 10 funnels — because each lesson lived only in that funnel's own rule file. The user asked that the blueprint keep itself current from later sessions.
**Rules updated:** retro.md (+1 destination row), funnel.md, funnel-gotchas.md (new).

## 2026-11-20 — new surface: HTML email

**Changed:** `references/surfaces/email.md` (new: build, skeleton, style, dark mode across client families, the Gmail lightness flip, background-image rule, three-variant logo, image-only CTA, self-check, capture); `references/surfaces/email-gotchas.md` (new: the "HTML emails" section and 3 email bullets moved verbatim out of `web-gotchas.md`, plus simulator/capture traps); `tools/email-shots/` (light / dark / gmail-sim fixtures × 420/320 through an iframe harness + the lightness-flip simulator); SKILL.md surface + build rows and triggers; `critic/modes.md` `email` section; `ui-critic` input + description; READMEs.
**Why:** email lessons from ~10 runs were scattered across web-gotchas, a project rule file and a handoff; each new mail set re-learned the dark-mode traps (Gmail flipping accents, logo vanishing, CTA labels inverting).
**Rules updated:** engine email.md + email-gotchas.md (new), web-gotchas (email section → pointer), critic modes (+email).

## 2026-11-18 — critic-round: tell a resumed critic which decision was superseded

**Changed:** `references/loop/critic-round.md` "Every round" — name the current layout decision and the one it replaces when resuming a critic.
**Why:** a resumed critic judged a dark variant "same layout as approved" against a layout the user had already replaced, and raised a false blocker.

## 2026-11-17 — web-gotchas: live-site screenshot as a device-mock screen

**Changed:** new section in `references/surfaces/web-gotchas.md` (wait out typing animations; never the fold the page already shows; capture at the screen aspect).
**Why:** a laptop mock showed a placeholder frozen mid-typing and repeated the bento's four cards.
**Rules updated:** engine web-gotchas (1 section).

## 2026-11-17 — figma-gotchas: pulling images out of a fold for code

**Changed:** new section in `references/surfaces/figma-gotchas.md` (get_screenshot is 1×; download_assets at 3×; instance-child ids; crop + rounded alpha).
**Why:** a web build needed the fold's laptop and feature tiles; screenshots came back at 141 px and instance ids were refused.
**Rules updated:** engine figma-gotchas (1 section).

## 2026-11-17 — web-gotchas: user-supplied screenshots stay as uploaded

**Changed:** narrowed the "mixed crops" bullet of "Re-theming a dark page to light": user-supplied screenshots are never faded, cropped or spliced; cards top-align instead.
**Why:** the user sent back a spliced, top-faded app screenshot the same day and asked for the original.
**Rules updated:** engine web-gotchas (1 bullet narrowed).

## 2026-11-17 — web-gotchas: re-theming a dark page to light

**Changed:** new section in `references/surfaces/web-gotchas.md` (white image art, transparent fixed bar over a two-pane shell, done ticks, equal screenshot cards from mixed crops).
**Why:** a dark funnel switched to light lost its white wordmark, headline lockup and laurels on white; its fixed bar let panel content read through (ui-check U7 block); green done ticks were round 1's blocker; a taller app screenshot was first cropped through its caption.
**Rules updated:** engine web-gotchas (1 section).

## 2026-11-13 — figma-gotchas: iOS → Android clones need a geometry re-anchor

**Changed:** one trap in `references/surfaces/figma-gotchas.md`.
**Why:** six Android frames cloned from approved iOS screens kept 353-wide cards, a terms line at the iOS bottom (an 84 px empty band), an iOS home indicator inside a shared sheet and an opaque status bar; the critic raised five blockers, then one more when a new scrim covered the status bar.
**Rules updated:** engine figma-gotchas (1 bullet).

## 2026-11-11 — figma-gotchas: glyphs from a real icon set, zoom at 2×

**Changed:** one trap in `references/surfaces/figma-gotchas.md`.
**Why:** a hand-typed wrench path rendered broken on a feature card; self-check and three critic rounds at 1× missed it, the user caught it after hand-off.
**Rules updated:** engine figma-gotchas (1 bullet).

## 2026-11-11 — figma-gotchas: WebP uploads, alpha-mask fades, chip re-anchor

**Changed:** three traps in `references/surfaces/figma-gotchas.md`.
**Why:** porting a web home page into app frames, an uploaded WebP rendered blank, a gradient alpha mask did not fade the photo, and right-aligned price chips were placed before they hugged their text and ran off the tile; each cost a self-check.
**Rules updated:** engine figma-gotchas (3 bullets).

## 2026-11-10 — web-gotchas: per-kind colours vs generic state rules

**Changed:** one section in `references/surfaces/web-gotchas.md`.
**Why:** a generic "unread, light theme" rule outweighed a kind's own colour, so one tile kind showed the wrong colour in exactly one state; no capture had that row, so the critic could not see it (caught by a per-kind capture after the round).

## 2026-11-10 — figma.md: ABSOLUTE keeps FILL width; image variant copies an existing image sheet

**Changed:** two traps in `references/surfaces/figma.md` (Plugin API traps).
**Why:** a grabber row switched to absolute kept a 393 FILL width and sat 24 px off centre; an image variant of a system pop-up was drawn as an inset card while the app's campaign pop-up uses a full-bleed header (two critic blockers, USELOG 2026-11-10).

## 2026-11-09 — figma-gotchas: mask order, Dynamic Island geometry

**Changed:** two lines in `references/surfaces/figma-gotchas.md`.
**Why:** a sheen mask placed above its content leaked onto a black island; island mocks cloned from a file frame were 4pt off-centre and content ran under the camera (critic blockers, USELOG 2026-11-09).






## 2026-11-07 — funnel: inspect merge-asset samples; label the missing-data case on every step

**Changed:** `references/surfaces/funnel.md` → Build: two bullets — open a frame of each reused email sample asset
before drawing UI over it (baked-in lock/caption); give personal-data slots their own missing-data labels and check a
"rendered" claim across every step of the funnel.
**Why:** a 7-funnel build from a PO sheet doubled a baked caption on the first capture, and critic round 1 blocked on
a fallback image labelled as the user's photo and on a later step contradicting the first step's no-render wording.
**Rules updated:** this file + the project's `.claude/design-rules.md` (rules 2–4).

## 2026-11-06 — web gotchas: email offer card type tiers, one-shell points, nbsp re-check

**Changed:** `references/surfaces/web-gotchas.md` (HTML email): offer card ≤ 3 type tiers; a standout point uses
weight, not a tile; re-measure all widths after a `&nbsp;` wrap fix.
**Why:** critic failed a rewritten 8-mail flow on 9 sizes in one card and a renewal tile breaking the list; the first
nbsp fix then left "waiting" alone on a line at 320.

## 2026-11-06 — web gotchas: email table headers on one line

**Changed:** `references/surfaces/web-gotchas.md` (HTML email): comparison headers nowrap, sized for the longest header.
**Why:** user asked for "Other AI Apps" on one line and a narrower label column.

## 2026-11-06 — web gotchas: email swipe rows, block gaps, muted mock buttons

**Changed:** `references/surfaces/web-gotchas.md` (HTML email): recipe for a horizontal card row (nowrap scroller in a
`table-layout:fixed` table, inside the column, mso grid fallback); blocks carry no trailing spacer when the builder
adds gaps; a drawn checkout's own button stays muted grey.
**Why:** the first carousel widened the whole mail; a 40+40 px double gap read as "too far"; the critic flagged a
green mock Subscribe as a second CTA.

## 2026-11-16 — web gotchas: copy also lives in design notes

**Changed:** `references/surfaces/web-gotchas.md` (HTML email): a copy swap reads the sheet's design-note cells too.
**Why:** a text table, a frame tag and card titles defined only in design notes were missed in the first pass.

## 2026-11-16 — web gotchas: tint fills vanish under Gmail flip

**Changed:** `references/surfaces/web-gotchas.md` (HTML email): measure a tint fill against its container after the flip;
give Gmail a solid fill through `u + .body`.
**Why:** number dots disappeared on cards in the Gmail simulator although the numerals passed.

## 2026-11-16 — web gotchas: copy swaps in an email set

**Changed:** `references/surfaces/web-gotchas.md` (HTML email): a <br /> between the sentences of a two-sentence accented
headline; after a copy swap, search every sheet sentence in the built HTML and accept only design-mapping misses.
**Why:** a 17-mail text update wrapped the new headline mid-sentence at 320 (critic note).

## 2026-11-06 — web gotchas: mid-tone buttons under Gmail flip

**Changed:** `references/surfaces/web-gotchas.md` (HTML email): a bright mid-tone fill with a dark label fails after
Gmail's flip; use a dark fill + white label. Rings in HTML mocks = coloured wrapper cells with a theme class.
**Why:** a checkout mock's green Subscribe measured about 2:1 in the Gmail simulator.

## 2026-11-06 — web gotchas: real screenshots in mass email

**Changed:** `references/surfaces/web-gotchas.md` (HTML email): redact a screenshot's values with solid bars, not blur;
cut rows that don't carry the message; crop inside its own frame; short crop and full column at <=340.
**Why:** a checkout screenshot blurred by its sender still read as a real address at 1x; the tall white raster
outweighed the heading in dark clients.

## 2026-11-06 — web gotchas: Gmail flip needs a darker accent; labels out of pictures

**Changed:** `references/surfaces/web-gotchas.md` (HTML email): a mid accent fails AA after Gmail's lightness flip,
so choose a darker light-theme accent and measure in the simulator; keep label text out of baked pictures.
**Why:** an 8-mail flow passed light and dark but failed in the Gmail sim on every badge, band and small numeral
(3.5–3.9:1); a hero picture's baked pills rendered at 6–8 px.

## 2026-11-06 — web gotchas: equal email frames, baked GIF text, merge-field names

**Changed:** `references/surfaces/web-gotchas.md`, HTML-email section: `table-layout:fixed` for side-by-side
frames, minimum size for text baked into GIFs, merge-field names come from the content owner's list.
**Why:** a hero's two frames measured 126 vs 128 px at 320 because a label sized one column; the critic blocked it.
Four of the template's merge fields had been coined by the builder and the user had to ask which were real.

## 2026-11-06 — web gotchas: HTML email captures and narrow tables

**Changed:** `references/surfaces/web-gotchas.md`, HTML-email section: headless Chrome's 500 px floor and the
iframe harness that captures true 420/320; local fixtures can go to `ui-critic` via `serve.js`; table cells at
320 (no `break-word`, unit on its own line); a winning column under Gmail's lightness flip; two image-label CTAs
kept at one width.
**Why:** a re-engagement email's first captures at "420" were really 500-wide crops; the critic then blocked
three things only visible at a true 320 (mismatched CTA labels, a value spilling its cell, 11 px labels), and
the first fix for the cell (`break-word`) split prices mid-word.

## 2026-11-06 — web gotchas: a horizontal pill row's edges in every scroll state

**Changed:** `references/surfaces/web-gotchas.md` gets "A horizontal pill row: measure its edges in every scroll
state", and `web.md`'s gotcha table points to it.
**Why:** a notification centre's pill row passed self-check at rest and was blocked in two verify rounds in a row:
the chosen last pill scrolled flush onto the screen edge, then — once the unread counts were gone — the row overflowed
by less than its own inset, leaving the last pill 1 px from the edge. Both were measurable by script; neither was
measured until the critic saw it.

## 2026-11-06 — figma: gotchas topic file; clones holding instances, variable fonts, sheet re-anchor

**Changed:** `references/surfaces/figma.md` was over its 8 KB cap. The image-fill and theme-preview traps
moved to a new topic file `references/surfaces/figma-gotchas.md`, linked from figma.md. Three new traps went
into the topic file:
- a cloned component's instance subtree is empty within the same script, so set overrides in a second call;
- copy `{family, style}`, not the whole `fontName`;
- re-anchor a sheet after hiding a button in it.

**Why:** in one run, overrides set on a fresh clone did nothing, a font copy threw, and a shrunken sheet floated
30 px above the screen edge. The critic blocked the sheet.
**Rules updated:** figma.md (moved 2 bullets, added 1 link line), figma-gotchas.md (new).

## 2026-11-05 — figma: the visible image is the last fill

- `references/surfaces/figma.md`. **Why:** thumbnails copied from a result screen took a hidden bottom fill.

## 2026-11-05 — flow: find hotspot controls inside the sheet; route left-half hotspots over the top

- `references/surfaces/flow.md` (hotspots). **Why:** in an iOS notification flow a hotspot snapped to a background
  screen's same-named button, and arrows from left-side controls crossed the screens they left.

## 2026-11-05 — loop: re-read a live Figma frame before each brief; label where a rule came from

- `references/loop/critic-round.md` (every round): new bullet. Re-read the Figma frame right before
  writing the brief, because the user may be editing it at the same time. Take the user's edits as the
  new baseline. **Why:** a verify round reported a fixed tap target as "not fixed": the user had resized
  that button by hand mid-run and changed the copy too (USELOG 2026-11-05).
- `references/loop/retro.md`: new "Say where a rule came from" paragraph. Rules from critic blockers carry
  "(critic <date>)". **Why:** a critic-made copy rule passed for a product requirement until the user
  asked who had ordered it, then relaxed it (USELOG 2026-11-05). **Rules updated:** these two files.

## 2026-11-05 — figma: assert name lookups in batch edits; screenshot themed components directly

- `references/surfaces/figma.md` (Plugin API traps): two new bullets. **Why:** in an iOS notification batch, a
  rename-by-layer-name hit two rows with the same name and overwrote an older row's photo on ten screens; and
  light-theme frames rendered dark when instanced inside a temporary frame, almost causing a false theme fix.

## 2026-11-05 — flow: re-snap tap hotspots after editing a screen in a flow

- `references/surfaces/flow.md` (tap hotspot paragraph): hotspots don't follow the control; after an edit
  that moves content in a screen used in a flow, re-snap them and re-check the outgoing labels. **Why:** a
  stale hotspot covered a footer and an arrow label straddled the frame — two extra verify rounds
  (USELOG 2026-11-05). **Rules updated:** this file.

## 2026-11-05 — app: money screens copy their numbers from one mock ledger

- `references/surfaces/app.md` → new "Money screens share one ledger". **Why:** a batch of wallet,
  history, notification and invite screens spent three verify rounds on numbers patched one screen at
  a time (USELOG 2026-11-05). **Rules updated:** this file.

## 2026-11-05 — flow: tap hotspots for arrows that start at a control inside an instance

- `references/surfaces/flow.md` → B. Figma flow: connectors cannot attach inside an instance, so a
  button-driven arrow starts from a dashed "tap hotspot" frame over the control; do every such arrow
  in one pass. **Why:** a flow critic blocked arrows leaving mid-frame, then a second verify round
  found the same defect on arrows that weren't named (USELOG 2026-11-05). **Rules updated:** this file.

## 2026-11-05 — figma: a new row's accessory sits at the column the sibling rows use

- `references/surfaces/figma.md` → "Adding a row": clone the sibling with the same shape (two-line
  from two-line), then place any accessory it lacks (chevron) at the absolute x of rows that already
  carry one. **Why:** cloned groups differed in width (343 vs 353); a 16 px inset left the chevron
  6 px off the column and cost a verify round (USELOG 2026-11-05). **Rules updated:** this file.

## 2026-11-02 — variants: hero comps before the whole page when the direction is open

- `references/modes/variants.md` → "Light variant": a new page with nothing to inherit gets three
  first-viewport comps (static, real content and images) for the person to pick before the full build.
- Why: an explainer page passed the critic twice and was rejected twice on look; three comps settled
  the direction in one answer. A PASS checks the build against its direction, not the direction.

## 2026-11-02 — figma: lookups that miss must throw; overlays take the target frame's size

- `references/surfaces/figma.md` → two traps from a large Figma run: a guarded lookup (`if (node)`) let a
  screen ship without the element it is named for while the script reported success; a sheet cloned
  from an 852-tall frame into an 887-tall one left a strip and a second home indicator.

## 2026-11-02 — figma: a new list row is a clone of a sibling row

- `references/surfaces/figma.md` → "Plugin API traps": to add a row to an existing list, clone a sibling row
  and swap its content. A hand-built row with the right look missed the icon slot, the gap and the font,
  and the critic blocked it in two rounds running (icon glued to the text, then 8 px off the icon column).

## 2026-11-02 — figma: a refilled clone keeps its fixed height

- `references/surfaces/figma.md` → "Plugin API traps": a cloned auto-layout card keeps a FIXED primary
  size, so the rows added when its children are rebuilt get clipped. Set `primaryAxisSizingMode = 'AUTO'`
  on it and its auto-layout parents, then re-anchor the bottom panel.
- From a large-lane Figma run (new chat screens built by cloning live components): the status card's
  footer buttons were cut off after a fix; caught by the builder's own screenshot, not the critic.

## 2026-11-02 — web-gotchas: chart headroom, nested scrollIntoView

- `references/surfaces/web-gotchas.md` → "Charts and tables that must read at phone width": a value label
  on a bar at the axis max needs headroom; `scrollIntoView` on a nested list scrolls the page on load.
- From a large-lane explainer page: the fixed-viewBox chart mistake already in this section was repeated
  because the surface reference and its gotchas were not opened before building (SKILL step 0). The rule
  was right; the run skipped it.

## v3.0 — 2026-10-31 — major versions with goals, tags; automation coverage measured from USELOG
**Changed:** numbering moves to major versions only (`VERSION`, `docs/versions.md`): v1 = the single-user
loop (old v0.1–v0.21), v2 = shared engine (v0.22–v0.28), v3 = eval-picked build skills + shared taste
base + ui-check U20–U34. Each has a goal, a time span and a git tag on both repos, so `git worktree add
… v2.0` reopens it; between majors, dated entries only. v4.0 is set before it starts: four goals, each
with a measure and a target, due 14/11/2026. New `tools/coverage/coverage.js` + data template
`task-catalog.json`: the repeated tasks, the steps each takes by hand and who does each now; it matches
USELOG runs to tasks and reports the frequency-weighted share automated, counting tasks that never
reach the loop too.
**Why:** 28 minor numbers with no goals said that things changed, not what each version was for or how
to get it back; and "how much of the repeated work does this take" had no number behind it.

## 2026-10-27 — hooks: re-copy agents after a local commit too
**Changed:** `setup/hooks.sh` re-copies `ui-critic`/`ui-builder` into the accounts on post-commit as well
as after a pull or rebase.
**Why:** a maintainer's own agent edits stayed stale in the installed copies until the next pull — the
critic ran on the previous instructions.

## 2026-10-27 — taste base: a shared default eye under every person's profile
**Changed:** new `references/taste-base.md` — the fifteen taste axes distilled from the maintainer's
profile (several hundred feedback messages), with quotes, dates, projects and theme-only rules taken
out; `[đo]` lines carry their ui-check U-ids. SKILL.md step 2, `ui-critic.md`, `ui-builder.md` and
`critic-round.md` read it first and the person's `~/.ui-loop/taste.md` on top (the profile wins). A
new user with an empty profile now runs on the base instead of on nothing. `retro.md`: a general
principle changed in a profile is mirrored here, anonymised; cap 11 KB (`size-check.sh`). Data
template and how-it-works say so.
**Why:** other people's runs had no taste at all until their own feedback built one, and their output
showed it. The base gives every install the same starting eye; personal feedback still steers.

## 2026-10-27 — desktop from a phone app is its own design (engine rule, every user)
**Changed:** 🔒 rule in SKILL.md step 3 (Build): write the desktop layout in the brief before building
a desktop screen from a phone source — what the width adds, where the main action sits — and reuse only
components and tokens; a centred phone column or stretched phone stacks fails. Echoed in `web.md`,
`ui-builder.md` (self-check) and `ui-critic.md` (universal blocker), measured by ui-check U32/U33.
**Why:** it lived only in one person's taste profile (axis 14), so it reached the critic at the end and
never reached other users. Engine rules are read while building and ship to everyone.

## 2026-10-27 — ui-check U20–U34 from the taste profile; local pages served for the critic
**Changed:** `tools/ui-check/ui-check.js` gains U20–U33, `run.js` U34 — the taste profile's `[đo]` lines a
DOM measurement can decide: accent dose per block, chip shadow, same component in different looks, native
controls, body line-height, card inset, column tops, hero gradients per viewport, CTA on its own hue,
pre-filled inputs, one headline per fold, fixed layer over a control, narrow centred desktop, no primary
action in the first desktop viewport, endless motion under reduced-motion. New `serve.js` serves a local
folder over http; `run.js` takes a local path (served for the run) and `--theme-attr` for pages that
switch theme by attribute. `critic-round.md`: serve local targets automatically before every dispatch.
`ui-critic.md`: taste `[đo]` checks that ui-check measures are taken from Measured, not re-measured.
**Why:** the critic re-measured by eye what a script can count, and judged a file:// comparison from
screenshots only. Tuned on 10 pages from the build-skill comparison: the new checks re-found the
comparison critic's own findings (two looks of one add-to-cart button, native selects, a sticky tray over
a link, a label pushing a column down) without a critic round. Builders also could not switch an
attribute-themed page with `--themes`.

## 2026-10-27 — pages that persuade: impeccable only
**Changed:** SKILL.md step 3 — `landing` and code `funnel` load `impeccable` for new and refined pages,
brand or no brand; `design-taste-frontend` stays for product screens. web.md, skills.txt follow;
`building-landing-pages` v0.16 drops `design-taste-frontend` the same way.
**Why:** the maintainer's call — the one persuade brief in the comparison went to `impeccable`.

## 2026-10-27 — build skill split by kind of page, not by "has a design system"
**Changed:** SKILL.md step 3 — product screens (`web-app`) → `design-taste-frontend`, brand or no brand;
pages that persuade (`landing`, code `funnel`) → `design-taste-frontend` inside an existing brand,
`impeccable` when there is no brand yet; refining anything → `impeccable`. web.md and skills.txt follow.
**Why:** the previous split sent every no-design-system page to `impeccable`, but the only evidence for
that was a shop home page (a persuade page); on the app day-view brief `design-taste-frontend` gave the
most app-like screen. Still open: the refine row and the app-screen row have no critic verdict yet.

## 2026-10-27 — building-landing-pages follows the same split
**Changed:** `setup/skills.txt` names the skill in the taste-skill install (`@design-taste-frontend`), the
form the skills CLI matches. `building-landing-pages` v0.15 (its own repo) moves stage 3 direction and
stage 5 build to `design-taste-frontend` / `impeccable`, keeping `ui-ux-pro-max` for font-script checks.
**Why:** the landing lane loads that skill too; left alone it would have routed back to the two demoted
skills.

## 2026-10-27 — build skills: impeccable + design-taste-frontend; frontend-design and ui-ux-pro-max demoted
**Changed:** SKILL.md step 3 — `web-app`/`funnel`: `design-taste-frontend` for a new screen or page,
`impeccable` for refining and for a new visual world; `landing` adds `design-taste-frontend` for art
direction. Their measuring scripts count as self-check, never their critique/live/hooks. taste-skill's
house bans yield to a brand that pins violet or gradients. `frontend-design` and `ui-ux-pro-max` are no
longer loaded (`ui-ux-pro-max` only for font-subset lookups); `setup/skills.txt` adds taste-skill and
keeps the two demoted lines commented out. web.md, ui-builder, BOOTSTRAP, setup/README, how-it-works,
lineage follow.
**Why:** a comparison — the same brief built once per skill, three briefs (a branded purchase page, a
brand-new shop home page, an app day view). With a brand system the skills converged; without one,
`impeccable` and `design-taste-frontend` gave distinct, subject-specific directions while
`ui-ux-pro-max` proposed off-subject palettes and patterns and `frontend-design` read thinner. The
maintainer judged the same way.

## 2026-10-27 — critic: serve local files over http, never file://
**Changed:** `references/loop/critic-round.md` → "Before round 1": never give the critic a `file://`
URL; serve the folder over `http://127.0.0.1` first.
**Why:** a skill-comparison eval (same brief, one build skill per variant, compare-mode critic):
both critics got `file://` targets, Claude in Chrome refused them, and they judged from captures
only — no hover, filter, add-to-cart or payment state could be checked.

## 2026-10-21 — dark→light fork leaks, sticker clipping, 3D flattening, self-measured scenes
**Changed:** `web-gotchas.md` → "Forking a funnel into another brand": five bullets — what a dark shell leaks into a
light re-theme; never `overflow:hidden` a sticker box; `filter` flattens `preserve-3d`; size a scene from a one-screen
flex column + container units, not from a JS measurement of itself; probe media-block insertions outside their width.
**Why:** a light paper-collage fork of a night funnel: critic rounds 1–2 found dark review cards and a sliced sticker
band; the builder hit a lid whose mirror never showed, a CTA pushed below a short screen, and phone rules applied at 1440.

## 2026-10-21 — funnel forks: remap hard-coded colour triples; CTA vs viewport in the reveal probe
**Changed:** `funnel.md`: a re-themed fork greps the parent's old-accent rgba/hex triples across every file and
remaps them in one pass, then hue-checks AI-generated props; the reveal clearance probe also measures the CTA's
bottom against the viewport.
**Why:** a seasonal fork's critic rounds 1–2 found ~40 leftover old-accent colours and a violet flag inside a
generated bunting, and a desktop CTA below the fold that the object↔CTA probe didn't see.

## 2026-10-20 — fork restyle: class collisions, per-width CTA fit, hard-coded shell colours
**Changed:** `web-gotchas.md` → "Forking a funnel into another brand": prefix added classes; measure CTA label vs
arrow at every width after width/label changes; sample computed backgrounds at the top bar and pinned CTA.
**Why:** two sibling re-themes of one funnel shell: a new `.fl` class broke the paywall footer; a phone-only label
fix regressed on desktop; a hard-coded maroon in the shell outlived three re-themes.

## 2026-10-20 — fork restyle: swapped assets, invisible tap-eaters, motion sampling
**Changed:** `web-gotchas.md` → "Forking a funnel into another brand": a replaced image inherits the old one's
aspect-ratio; hidden animated parts get `pointer-events:none`; sample moving parts every ~150 ms; `animation:none`
on an entry-animated element leaves it invisible; particle layers sit behind content.
**Why:** a funnel re-themed from one poster ref: the offer box overlapped the pinned CTA on short phones and a
hidden pass blocked the CTA on a short desktop (both found by DOM probes, not screenshots); critic round 1 blocked
on petals over text; a pop overshoot touched the headline only between frames.

## 2026-10-20 — fork restyle: prop image sizing, open/close by halves
**Changed:** `web-gotchas.md` → "Forking a funnel into another brand": a prop `<img>` keeps its height attribute
when CSS sizes only the width (set the other side `auto`); open/close a photo prop by sliding halves, never `scaleX`.
**Why:** a funnel fork restyled from two poster refs: both props mis-sized silently (caught by a DOM probe), and a
stretched-curtain intro distorted the hands (caught in self-check before the critic).

## 2026-10-20 — iPhone gotchas round 2, design-file placement, funnel delivery checks
**Changed:** `web-gotchas.md`: corrected "Scale-up reveals stay sharp" (CSS `zoom` broke the card's rounded
clip on iPhone — lay the copy out in px at final size, no zoom, no scale; keep glow room inside clipping
parents); new "What Chrome screenshots hide on an iPhone" (blurred video blobs, a container mask fading
its text, full-bleed sideways scroll + `scrollWidth` check, orphaned sticky bands, filter shadows cut);
new "Placing an asset exactly as a design file shows it" (fit by pixel difference); rembg notes (numpy
shim, see-through holes, pale-on-white keying). `funnel.md`: "like the original" = its arrangement;
claim/release protocol between parallel sessions; verify production serves each deploy.
**Why:** a seasonal funnel project over 17–19/10: four iPhone-only defects reported from screenshots that
Chrome captures didn't show; the earlier `zoom` advice caused one of them; an asset placed by a design
file's x/y missed twice; about one deploy in six had to be repeated.

## v0.28 — 2026-10-21 — install with no commands and no questions
**Changed:** `setup/check.sh` prints `ok`/`MISSING` per part (engine, data, mirror, skill link, agents,
CLAUDE.md block, build skills, ui-check runner, git/node/npm/Chrome) and changes nothing; exit 1 if
anything is missing. `CLAUDE.md` at the repo root: a session started in this folder runs it on the
first message (any message) and, if anything is missing, follows `setup/BOOTSTRAP.md` to the end.
README's first line tells Claude the same when it is handed the repo URL. BOOTSTRAP step 0 now
finds out instead of asking: an existing `~/.ui-loop`, else a URL the user gave, else the user's
one private repo with `taste.md` + `USELOG.md` at the root (via `gh`), else a new profile; the
user's other accounts on the machine by a shared `skills` link; mirror on with a data repo.
**Why:** the user wanted a new machine to set itself up by reading a file, without typing commands.
Claude still needs one message to act; that message can be anything. Tested: check.sh on this
machine (all ok, exit 0) and on an empty account (every part MISSING, 13 build skills listed); the
data-repo search finds exactly the maintainer's data repo.

## v0.27 — 2026-10-21 — one sentence sets up a new machine
**Changed:** `setup/BOOTSTRAP.md` — instructions for Claude on a new machine/account: ask only the
data repo URL, check git/node/Chrome/repo access, clone or update the engine, run
`install.sh --data … --mirror --with-skills`, verify (install rerun clean, plugin list, data folder,
a ui-check smoke test on a `data:` page, agents present), list what only the user can do (Figma
`/mcp` login, a browser for the critic, a new session), report a ✅/⚠️ table. `install.sh
--with-skills` runs each missing build skill's install command once (`setup/skills.txt` now holds
shell commands: `claude plugin install …`, `claude plugin marketplace add …`, `npx skills add …@… -g
-y`) and installs playwright-core for ui-check; `--dry-run` prints them. INSTALL.md opens with the
sentence to paste.
**Why:** the user asked what to tell Claude on a new machine so it installs everything and is ready.
Tested: dry run on an empty account (13 missing skills → 9 commands, the Figma plugin once);
`claude plugin install` on an installed plugin is a clean no-op; `--with-skills` for real on this
machine installed playwright-core and the rerun reported the runner ready; the smoke test fires
U4 + U5.

## v0.26.1 — 2026-10-21 — anonymise two leftover names

**Changed:** `references/surfaces/landing.md` and one older CHANGELOG entry named a personal landing
project; both now say "a personal landing project".
**Why:** the engine is public and keeps project and person names out (v0.22). Found by scanning
the tree for known private names. Earlier commits still contain the name; history was not rewritten.

## v0.26 — 2026-10-20 — ui-check: the measurable rules, checked while building
**Changed:** `tools/ui-check/` — `ui-check.js` measures 19 script-measurable rules in the page (U1–U19:
broken images, overflow, clipped text, wrapped button labels, tap targets, contrast incl. through
gradients and over media, translucent fixed/sticky layers incl. `::before/::after`, overlapping fixed
layers, placeholder/raw names, lone last words, icon/text centres, unequal siblings, chip padding,
small text, display type, line length, native scrollbars, card in card, two primaries) in ~30–120 ms;
`run.js` runs it headless (playwright-core + installed Chrome, bypasses CSP, no tokens) with widths,
themes, scope and localStorage presets. SKILL.md step 4: run it after every change, fix every
`block`, zoom on every `?`; small lane scopes it to the element. Its output goes to the critic as
Measured; `ui-critic` treats it as leads (blocks become blockers once zoomed, `?` judged by eye,
no re-measuring). Retro: a new `[đo]` rule a DOM measurement can decide becomes the next U check.
**Why:** the user asked to improve during design instead of waiting for the critic. Of 322
findings the critic made in real runs, ~31 % were fully script-measurable and ~20 % locatable by
script for an eye to confirm. Tested on a fixture with planted defects (every check fires, clean
controls don't) and on two real pages of the first project at 390/1440: after fixing four
false-positive sources (whole-page gradient wash, two-tier button labels, ::before veils, repeat
noise) it reported real defects only (truncated tile titles, a 19 px "View all", 36 px primary CTA,
a lone last word). A local static server was tried for in-pane injection and dropped: page CSPs
block it.

## 2026-10-20 — engine mirror in the data repo (`--mirror`)
**Changed:** `setup/mirror-engine.sh` copies the engine's committed tree into `~/.ui-loop/engine/` and
commits it there ("engine mirror: <sha> <subject>"), then pushes. `setup/hooks.sh` is now the single
hook body for `post-commit`, `post-merge`, `post-rewrite` (re-copy agents after a pull where they
are copies; refresh the mirror if `~/.ui-loop/engine/` exists). `install.sh --mirror` opts in; hooks
are now always installed. The mirror is read-only: SKILL.md says never read or edit it.
**Why:** the user wanted the private repo to hold everything, engine included. A hand-kept copy would
drift (it just did with CHANGELOG); an automatic one can't. Tested in a scratch HOME: install
→ first mirror commit; an engine commit → hook → second mirror commit.

## 2026-10-20 — every engine change is logged in two CHANGELOGs
**Changed:** `references/loop/retro.md` — an engine change gets an entry here (no names, quotes or
paths) **and** the same entry with the real context (project, run, the user's words) in the user's
`~/.ui-loop/CHANGELOG.md`. `setup/data-template/CHANGELOG.md` added. Also back-filled the entry
below for ten `web-gotchas` commits that had none.
**Why:** after the split (v0.22) the user's own readable history had only the anonymised copy; the
real-name history survived only in git. The user wants their changelog kept and continued.

## 2026-10-19 — web-gotchas: HTML email (Gmail)
**Changed:** `references/surfaces/web-gotchas.md` (10 commits `d017ee1` → `78037d6`): judge HTML
emails with real merge values; Figma icons re-rendered transparent; banner text contrast and `<wbr>`
for short addresses; Gmail dark-mode inversion simulated and defended; overflow per client mode,
number+unit cells, fixed icon cells; no spacing on blend spans; findings from a real send in Gmail
iOS dark (coloured text, auto-links); light default + dark media, a Gmail-proof light theme;
versioned image filenames (Gmail proxy cache); a logo that follows Gmail's inversion via a
difference-blend split.
**Why:** a transactional email (USELOG 2026-10-19, ten versions with user reactions): long addresses
breaking mid-domain at 700 px, numbers without separators, orphans; the dark-mode defects only showed
in a real send. Logged late (2026-10-20).

## 2026-10-19 — step 3: verify before/after pairs

**Changed:** `SKILL.md` step 3 — diff a before/after pair before building on it. A pair from
an edit showcase was two different framings; the critic caught it a round later (USELOG
2026-10-19). No eval covers it.

## v0.25 — 2026-10-19 — cost: lanes, scoped/verify rounds, core vs archive, size caps
**Changed:**
- **A. Lanes** (SKILL.md "Lane"): small (one element, direction decided → self-check of the element
  and its neighbours at every width/theme it renders in, no critic, one USELOG line, rules only if
  the user reacts), medium (one section → one `scoped` critic round), large (as before). Escalate,
  never shrink after the fact; "sửa nhanh"/"chấm kỹ" set it. Global CLAUDE.md block says so.
- **B. Round types** (`references/loop/critic-round.md`, critic input 5): `full` · `scoped` (only
  the changed regions and what touches them, their widths/themes) · `verify` (round 2+: re-measure
  previous blockers + the regions the fixes touched; no full checklist or taste pass; shorter report).
- **C. Core vs read-by-topic.** SKILL.md 20.7 → 11.3 KB (dispatch template → `loop/critic-round.md`;
  learn/retro → `loop/retro.md`). `ui-critic.md` 19.6 → 16.2 KB (surface modes → `critic/modes.md`,
  read only for non-web surfaces). `web.md` 28.6 → 6.6 KB core + `web-gotchas.md` with a topic index
  (verbatim, line-checked: nothing lost). Taste: core `taste.md` (principles + thresholds + topics per
  axis, 🔒 on protected checks) + `taste-archive.md` (the full previous profile, verbatim).
- **D. Size caps** (`loop/retro.md`, `tools/size-check.sh`): SKILL 14 KB, critic 17 KB, surface core
  8 KB, taste core 12 KB; project design-rules uncapped. Over a cap: merge (keep all citations) →
  move the story to the archive → demote to the archive (never delete; never a 🔒 rule; only if
  uncited in the last 30 USELOG entries; reachable by topic). Promote back + 🔒 when the problem
  returns. Each move is its own commit and its own "Đã cập nhật luật:" line.
**Why:** the user: every run costs a lot of tokens and time, small edits most of all. Measured:
critic rounds 100–160k tokens (≈28k of it static reading: critic 20 KB + taste 43 KB + project
rules 24 KB), runs 300–480k; the main session loaded ≈121 KB per web run; small fixes ran the
full matrix; core files only grew (taste 25 → 43 KB in five days).
**Expected (static reading only, before screenshots):** main session per web run 121 → 68 KB
(large) / ≈14 KB (small); critic per round 92 → 55 KB (full/scoped) / ≈27 KB (verify). Small lane
drops the critic entirely. **To measure:** `Lane:` and `Cost:` on every USELOG entry from now; re-run
the git-history eval to check the critic misses nothing more (not run yet).

## v0.24 — 2026-10-19 — INSTALL.md + uninstall
**Changed:** `INSTALL.md` at the root: prerequisites, three cases (first time · new machine with
existing data via `--data` · another Claude account on the same machine), commands for
macOS/Linux/Git Bash, PowerShell and cmd, how to verify (installer output, `/agents`, `/ui-loop`,
a "chỉ chấm" test), optional tools, moving `~/.ui-loop` to a private repo, update, uninstall,
and a table of the errors seen so far. `install.sh --uninstall [dirs]` removes the skill link,
the agents (only if they are ui-loop's) and the CLAUDE.md block; never the clone or `~/.ui-loop`.
**Why:** the user asked for an install guide that works on another machine or account as is.
The cmd line was tested from a real `.bat`, the PowerShell line from powershell, uninstall on
a scratch account (CLAUDE.md's own content kept, clone untouched).

## v0.23 — 2026-10-19 — public
**Changed:** `hieunc-apero/ui-loop-shared` made public, MIT (same as `building-landing-pages`). Before
that, project and client names were replaced throughout (the first project → "project A" / "the
first project", campaign funnels → "seasonal funnel N", the second account's taste file → "a
second user's"), a Figma fileKey/node id removed, and `setup/maintainers.txt` lists GitHub logins
instead of emails. Retro for non-maintainers: fork if needed, then a pull request. History squashed
to one commit so no earlier wording is public.
**Why:** the user asked to make the shared engine public.

## v0.22 — 2026-10-19 — split: shared engine + one data folder per person
**Changed:** the repo is now only the engine, published as `hieunc-apero/ui-loop-shared` with a fresh
history. Everything that belonged to one person moved to their **data folder `~/.ui-loop/`** (its
own git repo): `taste.md` (was `knowledge/taste/<user>.md`), `projects.md` (was
`knowledge/projects.md`), `USELOG.md`, `evals/` cases and results. SKILL.md gains "Two folders" and
reads/writes there (steps 2, 5, 8, 9, 10); no profile → run without one and say so. Critic and
builder read `~/.ui-loop/taste.md` and no longer fall back to the maintainer's profile. Retro:
data folder commit + push; engine changes push straight only for `setup/maintainers.txt`, others go
to a `proposal/…` branch + PR, and engine edits must carry no one's names, quotes or paths.
`install.sh` creates `~/.ui-loop` (clone with `--data <url>`, or `setup/data-template/` + `git init`).
`tools/taste-mining/` (was `knowledge/taste/mining/`); `evals/README.md` keeps the method only.
`.gitignore` blocks the old personal paths so a session still on old instructions can't push them.
**Why:** the user wants teammates to use ui-loop. In one repo they would have read the maintainer's
taste quotes and run log, been judged by someone else's taste, and needed write access for the
retro, mixing their lessons into the maintainer's files.
**Kept:** the full pre-split history, with all data, stays in the maintainer's private data repo (= their
maintainer's `~/.ui-loop`).

## v0.21 — 2026-10-19
**Changed:** `SKILL.md` step 3 — load the surface's build skill **with the Skill tool** before building
(table per surface: `frontend-design` / `impeccable`, `building-landing-pages`, `figma-use`, SwiftUI
skills); skip only for a named one-or-two-property fix; step 4 self-check re-asks. USELOG format gains a
**Skills loaded:** line; `ui-builder` names what it loaded. `setup/skills.txt` lists the build skills
with their sources; `install.sh` reports the missing ones per account (installs nothing).
**Why:** counting Skill calls across all transcripts: 55 ui-loop runs, `frontend-design` loaded 3
times, `impeccable` 5, `ui-ux-pro-max` 3 — the references said "load X" and runs read past it. And a
new machine had no way to know these skills were expected.
**Measure:** share of USELOG entries from here on with a build skill on the Skills loaded line.
`building-landing-pages` installs from the public `hieunc-apero/building-landing-pages` (same skill,
project names stripped); no extra private repo needed.

## v0.20 — 2026-10-19
**Changed:** `setup/install.sh` rewritten as a real installer — takes one or more config dirs (one per
account; default `$CLAUDE_CONFIG_DIR` / `~/.claude` plus every account installed before), links the
skill (symlink, or a junction on Windows without symlink rights), links agents (copies when symlinks
are refused, plus git hooks that re-copy after every pull/rebase), and writes the global auto-invoke
+ retro block into each `CLAUDE.md` between markers, replacing an older hand-copied block. Idempotent.
`.gitattributes` keeps `*.sh` LF so it runs after a Windows checkout. `setup/README.md`: new machine /
new account / PowerShell, what gets installed, optional MCPs, what private data the repo carries.
**Why:** user asked to package the set so it installs on another machine or account. Old script
only copied agents into `~/.claude/agents` and left `CLAUDE.md` to be pasted by hand.
Tested on two empty and pre-filled fake config dirs (twice each, and with a stale copy refreshed by
the hook), then installed for real into `~/.claude` and `~/.claude-trung` (CLAUDE.md text unchanged
apart from the markers).

## v0.19 — 2026-10-16
**Changed:** `references/surfaces/funnel.md` — a code funnel reads web.md's atmosphere-layer section before
changing a backdrop; `SKILL.md` step 6 — the user ending the loop is a stop condition (ship, list what is
unverified); taste axis 8 — moodboard genre faces, blackletter V, iconic prop silhouettes.
**Why:** Seasonal funnel 2 moodboard pass re-hit two traps already documented in web.md; user cut round 2 with
"k cần loop, deploy đi".

## v0.18 — 2026-10-16
**Changed:** `references/surfaces/web.md` — new section "A whole-page atmosphere layer": z-index:-1
with only `html` painting the base, mirrored turbulence tiles, mask every layer edge, measure muted
text under the bright mist.
**Why:** Seasonal funnel 1 haze pass: round 1 blocked on a hidden phone buy button (isolation trap) and
a stage/panel seam; three self-check rounds went to tile seams and layer edges.

## v0.17 — 2026-10-16

- `references/surfaces/web.md`: entrance frames can be missing in the first screenshot (re-shoot,
  or pause and step `currentTime`); a clip on a translating element rides with it; `overflow:clip`
  for fixed layers; recipe for photoreal props (Figma generate_image → green key → WebP).
  Evidence: funnel 3 offer, rounds 1–2 both blocked on the arm showing under the pot. No eval
  covers this; score n/a.

## v0.16 — 2026-10-16

**Changed:** `references/surfaces/funnel.md`: check each spec add-on against the data at its step
(no reveal without an output; no face-anchored overlays on arbitrary photos); re-read the PO sheet
before hand-off. Maintainer's taste file: axis 7 (effects make sense on real data; a paywall sells what
is waiting) and axis 1 (phone story headlines 28–34px).
**Why:** Seasonal funnel 2 paywall: the user rejected the sheet's sparkle-wave reveal. The first
replacement failed the critic (an accessory on a blurred photo sat on the lock). The sheet changed
mid-run.

## v0.15 — 2026-10-16

**Changed:** `references/surfaces/funnel.md` — a fork re-reads its parent's rules before every
round; rising/swinging step animations get DOM clearance measured across viewport heights;
scripted-capture hygiene (per-run metrics, fonts/requests logged in the flow run).
`references/surfaces/web.md` — nested `background-clip:text` ghosting; choose display faces
from a side-by-side test sheet of the real headlines.
**Why:** Seasonal funnel 2 ran 4 critic rounds: 2 of them blocked on parent rules written after the
fork, 1 on an overlap only visible at a shorter viewport, 1 false blocker from a capture run
that lost its fonts. No eval covers these yet.

## v0.14 — 2026-10-16

**Changed:** `ui-critic` — two measurement traps from the effectiveness eval: (1) a *Clean* claim
is a measurement: name the selector and raw value, read pseudo-elements, confirm what's under a
translucent element with `elementsFromPoint`; (2) "distinct / looks the same" judged from a
per-card structure table (image count, sizes, arrangement, subject, files), not a description.
New `evals/2026-10-16-effectiveness/report.md` (Vietnamese): real-use, before/after and
controlled-eval numbers with method, cost and limits; `evals/2026-10-14-git-history/
results-2026-10-16.md`.

**Why / score:** user asked for numbers proving effectiveness. Real use: 76 blockers intercepted
in 30 loop runs (≈30/day), ≈75% of known issues caught before hand-off, complaints per UI commit
0.26 → 0.185, ≈65 min/day of user attention saved (range 17 min–2.6 h); cost ≈3–5 h agent time
and 3–5M tokens/day. Controlled eval on the 5 re-run defects: **2/5, unchanged from v0.3** — the
two persistent misses (C2.1, C4.2/C6.2) were the critic asserting instead of measuring, which is
what this version targets. Unprompted later-fixed findings on C2 rose 6 → 9.

**Not yet re-scored** after this change.

**Rules updated:** agents/ui-critic.md (2 traps, Clean evidence); evals (new report + results).

## 2026-10-16 — taste + web/funnel gotchas from a seasonal-funnel revision

**Changed:** the maintainer's taste file (axes 1, 5, 11, 12: theme wash, top-aligned phone columns,
logo decorations on a letterform, continuous soundtrack, breathing video frame, theme every inherited
surface); `references/surfaces/web.md` (animation-reset opacity, no-Range dev server, gradient defs in
hidden SVG); `references/surfaces/funnel.md` (cross-step media outside per-step markup).
**Why:** the user's 13-point revision of seasonal funnel 1 and three critic rounds on it.


## 2026-10-16 — funnel: deep links, inherited decisions, sticky rail; web: unreachable localhost

**Changed:** `references/surfaces/funnel.md` (three build notes: `?step=` deep link, a fork's
documented decisions go under Out of scope from round 1, sticky rail bottom space inside the grid);
`references/surfaces/web.md` (Claude-in-Chrome can't reach localhost → playwright-core + system Chrome).
**Why:** Seasonal funnel 1 run — round 1 blocked on an inherited "no Back", round 2 on a sticky
rail cut by the header, and ~5 tool calls went to a Chrome tab that could never load localhost.


## 2026-10-15 — web capture: show native scrollbars

**Changed:** `references/surfaces/web.md`, new section: launch without `--hide-scrollbars` and
list elements with a visible bar when the work touches scrolling.
**Why:** the user's white scrollbar couldn't be reproduced headless (0 px overlay bars); with
classic bars on, the critic caught a new bar a negative margin created in round 2.

## 2026-10-15 — measured values come from this round's capture

**Changed:** SKILL step 5 template, "Measured": measure on the capture being judged.
**Why:** the chat-fade run passed the critic pixel numbers from the previous capture; they
didn't match the file, and the critic spent its "Not checked" chasing the mismatch
(USELOG 2026-10-15, chat top fade).

## 2026-10-15 — brief lists reused shared components as out of scope

**Changed:** SKILL step 5 dispatch template — "Out of scope" names shared components the change
only reuses (toast, sheet) and where they land.
**Why:** round 1 of the project A payment run blocked on the shared job toast covering the Home
composer — a placement the user decided for every toast, not part of this change. It cost a
round and had to be moved to Out of scope in round 2 (USELOG 2026-10-15).

## 2026-10-15 — self-check on the real path; big sheets need a close

**Changed:** SKILL step 4 — features that react to the person leaving (background tab,
notifications, timers) are tested on the path the person takes, not the easiest one to script.
`agents/ui-critic.md` universal checklist — a sheet covering most of a phone needs its own
≥ 44 px close. Taste axis 15 (long work in the background).
**Why:** Project A notifications passed a test that left the screen first; the user's switch-tab
path never fired (USELOG 2026-10-15). The close-control finding recurred in a project file but
holds for every app.

## 2026-10-15 — figma capture: cached screenshots

**Changed:** `references/surfaces/figma.md` → "Capture for the critic": `get_screenshot` may
return a cached render after an edit; re-request with a different `maxDimension`, and say so
in the critic brief.
**Why:** in the ED-02a run the first post-fix screenshot showed stale copy. The round-2
critic was told to work around it and judged fresh renders. No eval covers it.

## 2026-10-15 — step 6: rewrite an overturned project rule before the next round; app.md: draw the size the complaint is about

**Changed:**
- SKILL.md step 6: when the user makes a decision mid-run that overturns a project rule,
  rewrite the rule before the next critic round.
- references/surfaces/app.md: when the complaint is about a size, add a frame at that size
  (375).
- figma.md: `detachInstance()` inside a loop invalidates IDs.

**Why:** in the multi-gen options B/C/D run, the critic kept citing rule 59, which described
the pill (Option A) that had been dropped. And "it takes too much space on small phones" was
judged on 393 frames only. No eval covers either.

## 2026-10-15 — figma.md: Plugin API traps

**Changed:** references/surfaces/figma.md, new section "Plugin API traps that cost a
round". It covers four traps: auto-layout frames get a white fill by default; binding a
variable can reset paint opacity, and instances can drift from the main component;
unloadable font families; and an instance must go back into the wrapper the original node
sat in. In the project A multi-gen run, three of the four critic rounds included a fix for
one of these. No eval covers Figma API mechanics.

## 2026-10-15 — step 5: fresh capture folder every round

**Changed:** SKILL.md step 5 — re-capture every state into a new folder each round. In the
Motion Control run, round 1's only blocker came from a screenshot taken before the fix it
judged. No eval covers capture hygiene.

## 2026-10-15 — step 5: re-check rule paths every round

**Changed:** SKILL.md step 5 — before every critic round (not only round 1), confirm each rule
and taste path exists. In the project A runs-tray run the taste file was merged and deleted by
another session between rounds; round 2's critic reported it missing and used the base
profile. No eval covers this (process step, not a judgement).

## 2026-10-15 — taste: one profile

**Changed:** the second account's taste file merged into the maintainer's and deleted, at the user's
request. The two
accounts (`~/.claude`, `~/.claude-trung`) are the same person. Their later quotes sit under
"**Later quotes:**" on each axis; axes 13 (Layering) and 14 (Desktop is designed) came across.
`knowledge/README.md` and `docs/how-it-works.md` updated.

## v0.10.13 — 2026-10-15

**Changed:** `references/surfaces/web.md` modals/embeds/audio → stale-ref misclick + script
clicks can't start audio; Chrome scrollbar-color vs ::-webkit-scrollbar gotcha. Taste axis 2:
page-wide controls in the first folds.
**Why:** Winamp run: a stale ref restarted the song instead of pausing; the skinned scrollbar
was silently ignored for a round; user moved the player to the top.


## v0.10.12 — 2026-10-15

**Changed:** `references/surfaces/web.md` → "Modals, embeds and audio": modal checklist up
front, status text follows real state, embed ready race + blocked-play fallback, critic must
not start audio.
**Why:** music run: three rounds each found one missing modal behaviour (dead ×, Esc scope,
focus trap); a Spotify `ready` race left the first play stuck; "NOW PLAYING" shown while idle.


## v0.10.11 — 2026-10-15

**Changed:** `references/surfaces/web.md` "Transient effects" → busy labels change layout;
keep them constant and measure height before/during.
**Why:** photobooth run round 1 blocker: the busy label wrapped the button row and jumped the
page on every shot, including the passive first-view flash.


## v0.10.10 — 2026-10-15

**Changed:** `references/surfaces/web.md` → "Transient effects" (position from the subject's
box, test mid-animation against fixed rows) and a pixel-art silhouette-first line.
**Why:** Babi-gotchi run used all 4 rounds: bones unreadable, labels on the egg outline, hearts
moved onto the stats row by a percentage fix, sprite silhouette off for three rounds.


## v0.10.9 — 2026-10-15

**Changed:** `references/surfaces/landing.md` → "Swapping in new copy": measure every text
slot at 360 + 390 per language, keep swapping messages in one grid cell, measure decorations
against text line boxes, restore typography from pandoc'd copy.
**Why:** user-rewritten copy run: card #17 overflowed, the wish message shifted the page by up
to 120px, titles ellipsis-cut at 360, and decorations collided with longer text three times.


## v0.10.8 — 2026-10-15

**Changed:** `references/surfaces/web.md` cursor section widened to "Cursors, stickers and tiny
icons": smooth die-cut via blur+threshold, opaque fills inside die-cuts, photos as critic
reference for likeness.
**Why:** chibi-sticker run: round 1 blocker was a translucent sleeve that read as a glitch;
round 2 noted stepped die-cut edges from feMorphology; likeness notes came from the photo
reference. No eval covers it.


## v0.10.7 — 2026-10-15

**Changed:** `references/surfaces/landing.md` → "Deploying a static page to Vercel" (.vercelignore
`.env*`/`.vercel`, curl-check they 404, CLI deploys aren't git-connected) and "Language switch"
(state in data, stagger animation not state; critic switches mid-state).
**Why:** A personal landing run: `vercel link` dropped an OIDC token file into the deploy folder;
the critic found a switch during "open all" lost card state. No eval covers it.


## v0.10.6 — 2026-10-15

**Changed:** maintainer taste axis 3 → "consistent style" = drawing treatment, not recolouring a
real subject; ask for a reference in the brief. `references/surfaces/web.md` cursor section →
catchlight ≤ 1 px on a pixel centre.
**Why:** user rejected the pastel-pink poodle cursor ("i meant a brown one like this"); the
brown redraw then failed round 1 on grey 1× eyes from a corner-placed catchlight.

## v0.10.5 — 2026-10-15

**Changed:** `references/surfaces/web.md` → "Cursors and tiny icons (≤ 32 px)": asset sheet +
canvas pixel read for the critic; build at 1× (pixel-grid features, ≥1.5 px outline, halo);
state variants differ in colour/silhouette.
**Why:** poodle-cursor run — the critic could only judge via a sheet and canvas reads; its high
note was a hover variant differing by ~4% of pixels, plus uneven eyes at 1× from a scale()
transform. No eval covers it.

## v0.10.4 — 2026-10-15

**Changed:** SKILL.md step 4 → fire the main interaction at 390 (DPR 2) during self-check;
`references/surfaces/web.md` → "Colour fixes: re-measure against every background" and
"The hidden pane freezes animation".
**Why:** birthday-page run: a DPR-only confetti canvas bug reached the critic because the
self-check clicked the CTA at desktop only; a contrast fix regressed on new tints in round 2;
critics twice reported rAF frozen in the hidden pane. No eval covers it.

## v0.10.3 — 2026-10-14

**Changed:** `references/surfaces/web.md` → "Measure in characters, not `ch`"; second-user taste
axis 14 quote ("áp cho các loại trang tương tự").
**Why:** a 68ch cap failed the critic's 65–75 character measure for two rounds (rendered
81–83). No eval covers it.

## v0.10.2 — 2026-10-14

**Changed:** `references/figma.md` → new "Restyling one component across many frames":
copy the style from the approved node per theme, scale shadow alpha (not only size) on
smaller targets, restyle the whole action group including sibling labels' font.
**Why:** a project A Figma restyle run failed round 1 on a full-alpha glow on a small pill and on
Manrope labels, then failed round 2 on the untouched sibling "Not now" button. No eval
covers it.

## v0.9.3 — 2026-10-14

**Changed:** `references/web.md` → "A layout swapped on the client": wait for hydration
before interacting when a media hook picks the desktop layout.
**Why:** an e2e and a capture both set a file before the desktop tree mounted and lost it.
No eval covers it.

## v0.9.2 — 2026-10-14

**Changed:** a second user's taste file ( from their post-hand-off feedback);
SKILL.md brief template names taste files by full path; `references/web.md` warns that a
capture dev server needs an already-ignored `distDir`.
**Why:** critic rounds reported "Read can't list taste/", so they only ever saw the maintainer's taste file; a
`.next-mock` build dir broke the user's dev server through Tailwind's scanner. No eval
covers either yet.

## v0.10.2 — 2026-10-14

**Changed:** SKILL.md step 6: also apply medium-confidence taste notes that are cheap and
inside the brief; hand-off lists only what was deliberately left, with the reason.
**Why:** the user replied "làm ik" to a hand-off's list of the critic's leftover notes —
a round they shouldn't have had to ask for. No eval covers it.

## v0.13 — 2026-10-14

**Changed:** new `flow` surface — check a whole user flow, not one screen.
- `references/surfaces/flow.md`: three kinds — A. live flow (funnel's walking rules + every named
  branch, Back/reload per step), B. Figma flow (graph from connectors), C. spec conformance
  (cases → screens/arrows: present / missing / extra / mismatched; pointer notes must resolve).
- `references/surfaces/flow-graph.js`: **read-only** script, run by the orchestrator through
  `use_figma` (figma-use loaded), so the critic stays read-only. Returns screens, notes, edges
  with exact `connectorStart/End` endpoints, and computed checks: orphan screens, dead ends,
  branches ending in notes, floating arrows, unlabeled arrows, duplicate screen names, screens
  that are not instances, arrow/screen bounding-box overlaps, golden path present.
- `ui-critic`: `flow` mode — computed checks are leads to confirm on screenshots, not verdicts;
  judges pointer notes vs missing screens, missing error/empty/cancel/pending branches; spec table.
- SKILL.md: `flow` in the surface table, `Flow graph:` / `Spec:` lines in the dispatch template,
  Vietnamese triggers ("check luồng", "rà luồng", "thiếu thừa màn", "đối chiếu spec").
- `funnel.md` marked as the live-walking part of `flow`; docs and READMEs updated.

**Why:** user asked whether the loop can check flows. Only live funnels were covered, never run;
yet most of the user's Figma work is flow review ("check lại toàn bộ luồng/design/màn với doc
gần nhất", "rà soát xem thiếu thừa màn gì", "mũi tên vẫn đè qua màn"), and the Figma critic
judged frames one by one.

**Tested (extraction only):** a 13-screen golden-path section of an iOS Figma file — `get_metadata`
shows connectors and labels but **not** their endpoints (elbow arrows can't be resolved from
geometry), so endpoints come from `use_figma`. Script returned 13 screens, 11 notes, 23 edges
and real leads: 8 branches ending in notes (incl. payment Huỷ / Chờ duyệt / Lỗi drawn only as
text, and pointers to CASE Q / T / Z to verify), a duplicated non-instance "Paywall (page 2.2.0,
bản sao)", 2 possible arrow-over-screen overlaps. Two API traps fixed on the way: a connector's
label is `connector.text.characters`, and reading a missing property on a Figma node throws, so
guard with `in`. **No critic flow-mode run yet.**

**Rules updated:** SKILL.md, agents/ui-critic.md, references/surfaces/{flow.md,flow-graph.js}
(new), references/surfaces/funnel.md, references/README.md, docs/how-it-works.md, README.md.

## v0.12.1 — 2026-10-14

**Changed:** `setup/install.sh` installs only files with agent frontmatter (`name:`).
**Why:** v0.12 added `agents/README.md`; the first install copied it into `~/.claude/agents/`,
where Claude Code would read it as a broken agent definition. Removed the stray copy.
**Rules updated:** setup/install.sh.

## v0.12 — 2026-10-14

**Changed:** repo restructured so a newcomer can tell what each file is. **Nothing deleted** —
every move is a `git mv`, so `git log --follow <new path>` shows each file's full history.
Root keeps only README, SKILL.md (must stay at the root to load as a skill), CHANGELOG, USELOG.

| Old path | New path |
|---|---|
| `LINEAGE.md` | `docs/lineage.md` |
| `references/{figma,web,landing,funnel,app}.md` | `references/surfaces/…` |
| `references/variants.md` | `references/modes/variants.md` |
| `taste/` (incl. `taste/mine/`) | `knowledge/taste/` (`…/mining/`) |
| `projects.md` | `knowledge/projects.md` |
| `install.sh` | `setup/install.sh` (now `cd`s to the repo root) |
| `global-CLAUDE.md.snapshot` | `setup/global-CLAUDE.md` |

New, in Vietnamese for the human reader: `docs/how-it-works.md` (what it is, who does what,
one run end to end, surfaces, modes, the three layers of rules and the scope tags, how it
learns, evals, history files, "where to change X", glossary); a `README.md` in every folder;
the root README rewritten as a start page with a folder map. Every path reference in SKILL.md,
agents, references and knowledge updated; `~/.claude/CLAUDE.md` updated to `knowledge/taste/`.
Entries below this one keep the old paths as they were written — use the table to map them.

**Why:** user asked for a structure a beginner can read at a glance, keeping USELOG and
CHANGELOG and nothing thrown away, with a document explaining how it works.

**Risk:** a session that cached the old paths in its context (e.g. a brief listing
the maintainer's taste file) will hit "file not found" once; SKILL.md is re-read on each invocation, so
the next run uses the new paths.

**Rules updated:** SKILL.md, agents/ui-critic.md, agents/ui-builder.md, knowledge/taste/mining/
README.md, docs/lineage.md, setup/install.sh, setup/global-CLAUDE.md + ~/.claude/CLAUDE.md (paths only).

## v0.11 — 2026-10-14

**Changed:** SKILL.md step 6 opens with "a verdict is never where the turn ends while something
is fixable": keep going in the same turn without reporting or asking between rounds; when the
user calls the critic directly ("chấm trang X"), report briefly and go straight into fixing.
Explicit stop list: review-only requests ("chỉ chấm", "đừng sửa"), eval runs, Out-of-scope
findings (offer, don't fix), a decision only the user can make (ask that one, fix the rest),
round cap. Global `~/.claude/CLAUDE.md` repeats it (snapshot updated).

**Why:** user asked whether the loop fixes on its own after grading. Inside a full ui-loop run it
did (step 6), but a direct critic request ended at the report — the first Home check in the
authoring session listed 9 blockers and stopped — and nothing forbade pausing between rounds to
report a FAIL.

**Rules updated:** SKILL.md step 6, ~/.claude/CLAUDE.md + global-CLAUDE.md.snapshot.

## v0.10.1 — 2026-10-14

**Changed:** critic, builder and SKILL step 2 load **the current user's** taste profile (passed
by path, plus any base it references) instead of "every file in `taste/`".
**Why:** v0.9.2 (other session) added a second user's taste file, and switched
the brief to pass taste files by path; three places still said "read every file in taste/",
which would have mixed two people's taste. Found while rebasing v0.10.
**Rules updated:** agents/ui-critic.md, agents/ui-builder.md, SKILL.md.

## v0.10 — 2026-10-14

**Changed:** rules are scoped by platform and medium.
- Tag scheme, two axes (untagged = everywhere): platform `[web]` · `[desktop]` (web ≥ 1024)
  · `[app]`; medium `[live]` (needs a running build) · `[figma]` (about the Figma file
  itself). Replaces the single `[web]` tag, which had silently meant "needs a running page"
  and conflated platform with medium.
- SKILL.md: brief declares platform (`web`/`ios`/`android`) and medium (`live`/`figma`);
  step 2 explains the tags, looks projects up in the new `projects.md` (Figma-only projects
  have no repo to find rules in), and requires new rules to be tagged; new `app` surface;
  dispatch template carries Platform/Medium.
- `references/app.md`: iOS/Android surface — build in Figma or native, capture (Figma nodes or
  simulator PNG paths), platform checklist (44 pt / 48 dp, safe areas, text sizes, tab bar ≤ 5,
  input above keyboard, sheets, both themes), web patterns that don't belong in an app.
- `ui-critic`: filters rules by scope, never blocks out of scope, reports how many it skipped;
  `app` mode.
- the maintainer's taste file: the few web-only points tagged (big canvas outside, hover).
- Project A (`project-a/.claude/design-rules.md`, edited not committed): all 44 rules retagged;
  rules 16, 20, 36, 45 now `[desktop]` (they would have been applied to iOS frames); 18, 26–29,
  32, 41 widened from web-only to every platform; colour section split — dark label on the
  gradient is `[web]`, the iOS app uses white (user, 18/09); new section G with 12 rules for the
  Figma-only iOS app (47–58) mined from the iOS Figma design sessions.

**Why:** user asked whether the agent can tell web rules from mobile-app rules. It couldn't:
judging iOS frames would have applied web desktop margins, the desktop workspace layout and
the dark-label rule, and the iOS app had no rules at all.

**Not yet tested:** no app-surface run yet.

**Rules updated:** SKILL.md, references/app.md (new), references/figma.md, projects.md (new),
agents/ui-critic.md, the maintainer's taste file, README.md; project A design-rules.md (uncommitted).

## v0.9.1 — 2026-10-14

**Changed:** `install.sh` and README no longer say agent changes need a new session.

**Why:** wrong claim, made since v0.1 and repeated to the user. Verified in the authoring
session: `ui-critic`, created mid-session, became dispatchable after a short delay (the first
call right after creation failed "not found"); `ui-builder` likewise; and a probe dispatch of
`ui-critic` after the v0.8 edit quoted v0.6–v0.8 sections verbatim — **edits to an existing
agent file are picked up mid-session too**. Skills are read at invocation, so SKILL.md edits
apply on the next call. What *does* need a new session: `~/.claude/CLAUDE.md`, which is read
once at start — but the retro obligation also lives in SKILL.md step 10, so it already applies.

**Rules updated:** install.sh, README.md (this entry).

## v0.9 — 2026-10-14

**Changed:** SKILL.md step 10 **Retro**, mandatory after every run (full loop, critic-only,
variants, partial, abandoned, and when the user reacts later). Walks four kinds of evidence
from the run — recurring blockers, wrong findings and their cause, the user's reactions,
the builder's own stumbles — and routes each lesson: project → `.claude/design-rules.md`;
how the user sees → `taste/<user>.md`; how the loop works → SKILL / references / agents +
CHANGELOG; one-off → USELOG only. Quality bar: evidenced, general, new (sharpen an existing
rule rather than add; delete or narrow rules that proved wrong). USELOG format gains a
**Rules updated:** line that is never omitted. ui-loop repo is committed and pushed; project
repos are edited, not committed. The reply ends with "Đã cập nhật luật:" so the user can veto.
The global `~/.claude/CLAUDE.md` repeats the obligation (snapshot updated).

**Why:** user's standing rule (2026-10-14): after running the skill or agents, always update
rules or guidelines from the run just finished. Until now learning was triggered only by
user feedback after hand-off (step 8) or by a gap the builder happened to notice (step 9),
so most runs taught the loop nothing durable.

**Risk to watch:** rule bloat. The quality bar and "prefer editing to appending" are the
guard; if `design-rules.md` or `taste/` grows past what a critic reads carefully, consolidate
in a dedicated retro and log it.

## v0.8.1 — 2026-10-14

**Changed:** `references/web.md` → "Capture without the browser tools": hand the critic every
screenshot by absolute path, never a folder.
**Why:** a round on project A's detail pages came back NOT REVIEWED — `Read` can't list a folder
and the critic's guessed file names all missed. No eval covers capture hand-off yet.

## v0.8 — 2026-10-14

**Changed:** a taste profile, measured.
- New: the maintainer's taste file — the user's eye across every project, as 12 axes — emphasis dose,
  primary/secondary, consistency, inner breathing room vs big canvas, alignment, image as
  centre, survives real data, modern-not-AI-looking (with their references), light mode as a
  first-class theme, one message per fold, motion that feels real, and the craft details behind
  a bare "xấu". Each axis: their quotes verbatim, what it means, `[đo]` checks with thresholds
  (accent count per block, chip/card text-to-edge padding, display letter-spacing and
  line-height bounds, icon/text centre ≤ 1 px, one primary per action group, outliers among
  same-type components) and `[gu]` questions.
- `ui-critic`: always reads `taste/`, judges dose relative to the block and the references,
  runs a **taste pass** after the universal checklist, tags every finding with its axis.
- `ui-builder`: reads `taste/`, walks axes 1–6 before reporting.
- SKILL.md step 2 loads the taste profile first; step 8 answers vague feedback ("xấu",
  "chưa đẹp", "thô", "quê") with **one question in the user's own vocabulary** instead of
  guessing, and routes lessons: project-specific → `.claude/design-rules.md`, how-the-user-sees
  → `taste/<user>.md`.
- `taste/mine/extract.py` + README: the script that pulled the user's messages out of every
  session transcript, so the profile can be re-mined and diffed later.

**Why:** eval scored the critic 1/3 on taste, and the /login run passed a card the user then
said didn't lift off the wall. Reading 471 of the user's design messages (2026-06-29 →
2026-10-14, ~250 sessions) showed why: their taste is almost entirely *relative* — "nổi hơn
chút, nhưng không too much" — on a handful of recurring axes, while the critic judged absolute
defects. About a fifth of their feedback was a bare "xấu" with no reason; the reason only
appears in the fix they then accepted.

**Not yet measured.** Next: the taste eval (≈10 of the user's own complaints with screenshots,
replayed before/after) and an exemplar library of approved states — both planned for the
session that re-runs the git-history eval. Baseline to beat: taste 1/3.

## v0.7.1 — 2026-10-14

**Changed:** auto-invocation. A new global `~/.claude/CLAUDE.md` (outside this repo) tells
every session to invoke ui-loop for any visible UI work without waiting for `/ui-loop`, with a
short skip list (one exact string/token change; non-rendering work). The skill's
`description` gains Vietnamese trigger phrases.

**Why:** user asked to stop typing `/ui-loop`. Description matching alone is unreliable —
`building-landing-pages` v0.12 logged a whole run where the skill sat unloaded because its
description didn't match. A standing instruction read at session start is the stronger
lever; a prompt-keyword hook would be stronger still but false-triggers, so not yet.

**Watch for:** runs where the skill should have loaded and didn't (log them), and the
opposite — ui-loop loading for trivial edits and spending a critic round on a one-liner.

## v0.7 — 2026-10-14

**Changed:** variants mode.
- SKILL.md: "Mode: one design, or several directions" under step 0 — when to use variants
  (user asks for options, or the direction of a new page/redesign is open) and when never to
  (fixes, polish, decided direction).
- `references/variants.md`: say the cost first; write N (default 3, 2–4) direction briefs
  that differ on named axes (layout, hierarchy, imagery, density, interaction, tone); dispatch
  N `ui-builder` agents in parallel — worktree per variant for code, page per variant for
  Figma; one `ui-critic` compare round over all N; polish only the winner through the normal
  loop; hand off winner + unpolished others side by side; clean up only after the user
  chooses; log "user chose ≠ critic's rank 1".
- New agent `agents/ui-builder.md`: builds one direction, commits to it instead of hedging,
  self-checks without self-grading, reports where the result is and how to reach each state.
- `ui-critic`: `Mode: compare` — full per-variant verdicts, then a ranking by intent fit,
  what each does best, what would need a redesign, "worth taking" from the others, confidence.
- `install.sh` installs every file in `agents/`.

**Why:** user asked whether one big manager agent should dispatch the rest. Answer: no — the
main session with ui-loop already is the manager, and a subagent can neither dispatch the
critic nor talk to the user. Where more agents genuinely help is parallel work; exploring
several directions at once is the highest-value case.

**Design choices worth testing:** one critic ranks all variants (consistent scale) rather than
N critics; the user sees losers unpolished (cost saving) — if users keep picking a loser, the
polish-only-the-winner saving is costing a round instead.

**Not yet tested:** no variants run has happened.

## v0.6 — 2026-10-14

**Changed:** `ui-critic` `tools:` lists every name the same browser and Figma tools appear
under — built-in pane (`mcp__Claude_Browser__*`), the pane from a cloud session
(`mcp__remote-devices__Claude_Browser__*`), Claude in Chrome (`mcp__claude-in-chrome__*`),
Figma plugin (`mcp__figma__*`) and the claude.ai Figma connector (`mcp__782a24fe-…__*`).
Procedure step 2 "Find your browser": use whichever set exists, prefer the built-in pane, and
return `NOT REVIEWED` rather than guess when there is neither a browser nor screenshots.

**Why:** two runs in other sessions (USELOG: Home/detail pages, /login) got a critic with only
`Read` and `Skill` and had to fall back to builder captures, while all seven runs in the
authoring session had the browser. An agent's `tools:` is an exact-name allowlist; a session
whose browser is exposed under a different server name silently drops it. v0.4's capture
fallback treated the symptom; this removes the likely cause.

**Not verified:** the cause is inferred from the tool-name mismatch, not reproduced. The next
run in a session that previously lacked the browser is the test — log whether the critic had
it. If it still doesn't, the session simply has no browser server, and the v0.4 capture path
remains the answer.

## v0.5 — 2026-10-14

**Changed:** `ui-critic` procedure step 5 gains two mandatory sub-steps: judge every image
with `zoom` on its region (never from the scaled whole-page shot), and test every
sticky/fixed element by scrolling it over content and reading its background/backdrop.
Project A rule 7 scoped to the Get the app page; the Home banner's bleed is intentional.

**Why:** first eval, git-history replay
([evals/2026-10-14-git-history](evals/2026-10-14-git-history/results-v0.3.md)):
- missed C2.1 — a transparent stuck filter bar over the grid — although rule 17 names it:
  the critic listed sticky elements but never tested one over content;
- taste recall 1/3, and all six runs reported the same limit: at 1440 the pane returns
  screenshots at 0.17–0.3 scale, too small to judge faces or illustrations;
- rule 7 produced the same false blocker in four Home runs.

**Score (v0.3 critic, 8 verified defects):** [đo] 4/5 (80%, all as blockers), [gu] 1/3
(33%), overall 5/8 (62%); 1 rule-caused false blocker repeated ×4. Mean cost per run 5.6 min,
47 tool calls, ~98k tokens. **v0.5 not yet re-scored** — re-running C2, C4, C6 is the test of
this change.

## v0.4 — 2026-10-14

**Changed:** SKILL.md step 5 — check the critic has its browser tools before round 1 and fall
back to builder captures if not; the dispatch template gains `Measured:` and `Out of scope:`.
`references/web.md` — "Capture without the browser tools": viewport captures after scroll,
pinned-bar geometry, a `metrics.json` that includes small elements inside changed controls,
one file per state. `ui-critic` — three measurement traps: full-page capture artefacts
(lazy-load black tiles, fixed bars mid-page), a given measurement beats a pixel sample,
out-of-scope items never block.

**Why:** second real run (USELOG 2026-10-14, Home video grid / detail pages). Round 0 was
lost because the critic started without browser tools; of the remaining false blockers, two
were full-page-capture artefacts, one a contrast sampled from pixels when the computed 6.9:1
was in the brief, one a pre-existing site-wide header.

**Score:** not measured — the git-history eval cases drive a browser and don't exercise the
capture-folder path. Next run of this kind is the test.

## v0.3 — 2026-10-14

**Changed:** one entry point for four surfaces. SKILL.md gains step 0 (surface) and
`references/{figma,web,landing,funnel}.md`, each naming the build skills to load, how to
capture for the critic, and what's specific to it. `ui-critic` gains read-only Figma tools and
surface modes: `landing` (runs the `verifying-landing-pages` rubric), `funnel` (walks ordered
steps with test data, never purchases), `figma` (screenshot + node data: contrast from fills,
raw values vs variables, auto-layout, layer names), and code-vs-approved-Figma drift. Project A's
rules gain a `[web]` tag on the 12 rules that only make sense on a running page.

**Why:** user's goal (2026-10-14): one agent that designs in Figma and designs + codes FE for
web app, landing and funnel. v0.2 judged only browser targets.

**Not yet tested:** figma, landing and funnel modes have not had a real run.

## v0.2 — 2026-10-14

**Changed:** SKILL.md step 1 — describe the page from what renders now, not from memory.
Project A rules: rule 13 gets its intended exception (Home cards on phone), new rule 32 (features
behind a flag show "Soon" and aren't clickable — not a defect).

**Why:** first run (USELOG 2026-10-14). Of 9 blockers, 2 were false and traced to rules that
didn't record intentional decisions, and one taste note was a phantom caused by the builder's
brief listing a section that no longer exists. Both are fixes to *inputs* of the critic, not
to the critic.

## v0.1 — 2026-10-14

**Changed:** first version.
- `SKILL.md`: brief → load project rules → build → self-check → `ui-critic` → fix, ≤ 4 rounds
  → hand off (screenshots, critic catches, what's still uncertain) → learn (user corrections
  become rules).
- `ui-critic`: read-only, never reads code, own browser tab, 390/820/1440 × dark/light,
  universal checklist + project rules, `VERDICT: PASS|FAIL`, blockers carry measurements.
  Lifted heavily from `landing-page-auditor` (see LINEAGE).
- Project A `.claude/design-rules.md`: 31 rules from ~45 web commits, tagged `[đo]` (critic
  blocks) / `[gu]` (critic advises).

**Why:** the user had been designing project A web by giving visual feedback round after round.
Asked whether that could become an agent. Two decisions, both the user's push-back on the
first proposal:
1. Agent that self-loops instead of a skill that hands every draft to the user — accepted,
   with the critic split out as its own agent so the builder doesn't grade its own work.
   The loop stays in the main session because subagents can't dispatch subagents.
2. Generic skill + per-project rules instead of a project A-only skill.

## 2026-10-16 — self-check at 390×664
SKILL step 4: shoot phones at 390×664 (Safari with toolbars) as well as 390×844. Funnel 3's offer
passed at 844 and broke on the user's iPhone (ticket over title, title under logo). No eval covers it.

## 2026-10-26 — figma.md: reskinning a whole flow into another product's language

A large Figma run redrew about 60 screens of one app's sign-in/account flow in another app's
design language. Lessons added to `references/surfaces/figma.md`:
- build a local kit from the target's own components and art first;
- rebuild inside the existing main components so instances and arrows follow, and detach the
  instances whose main component was deleted;
- a `use_figma` call that throws is rolled back entirely;
- a TEXT property's default leaks into variants meant to be empty;
- `resize()` resets hug.

Critic: round 1 FAIL with 4 blockers, round 2 PASS.

## 2026-11-20 — Figma gotchas + redrawing a competitor's screen list

**Changed:** `references/surfaces/figma-gotchas.md` +3 (a Starter-plan file cuts the MCP off → build in a paid-team file and have the user copy the page; resizing a main component does not reach every instance; compute a new palette's text/background contrast before drawing many frames). `references/surfaces/app.md`: new section — when redrawing a competitor's screens, change at least one structure per flow, and illustrate media up front.
**Why:** a 97-frame redesign run (USELOG 2026-11-20): MCP cut off in the source file; round 1 flagged whole-file contrast, icon-tile media placeholders and three flows that kept the competitor's arrangement; round 3 failed on chip instances that kept their old height.
**Rules updated:** figma-gotchas.md, app.md.

## 2026-11-20 — figma-gotchas: colour options as variable modes; decor by measured free space

**Changed:** `references/surfaces/figma-gotchas.md` +2.
**Why:** after hand-off the user asked for a cuter style and other colourways for a 97-frame file; options as variable modes made the pick a one-pass roll-out, and decor pasted at fixed coordinates failed a critic round with 6 blockers until it was placed by measured free space.
**Rules updated:** figma-gotchas.md.

## 2026-11-20 — figma-gotchas: bound paint base colour

**Changed:** `references/surfaces/figma-gotchas.md` +1 — bind paints with the variable's real value as the base colour.
**Why:** a critic round flagged a "black border" the user had asked to remove; the node was bound to the pink variable in the right mode but rendered black until rebound with a pink base.
**Rules updated:** figma-gotchas.md.

## 2026-12-10 — figma.md: store screenshots
Real UI over half the set; tablet sets rebuilt at tablet points from app nodes; zoom UI 1.15–1.25 with chrome cropped via a viewport frame; export frame sized to content; each screen proves its headline.

## 2026-12-10 — figma.md: store screenshot zoom
Zoom raised to 1.5–1.7× (600–700 pt viewport); hide hard-edged blurs/gradients exposed by zoom; reuse the phone set photos; hand over editable frames, not only PNGs.
- 2026-12-16 — flow: every branch-screen button gets its own arrow; far targets end on a named exit chip (Lensie input-filter v2 critic r1).
