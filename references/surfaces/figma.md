# Surface: Figma

## Build

- Load `figma-use` before **every** `use_figma` call — the Figma MCP marks it mandatory and
  skipping it causes hard-to-debug failures. For a full screen or multi-section layout also
  load `figma-generate-design`; for a component library `figma-generate-library`.
- Start from the file's design system: `search_design_system`, `get_variable_defs`,
  `get_libraries`. Bind fills, radii, spacing and type to existing variables/styles. A raw hex
  in a file that has variables is a defect, not a shortcut.
- Use auto-layout for anything that holds content; fixed positioning only for illustration.
- Real images over grey rectangles — `upload_assets` from the project's own assets (e.g.
  `apps/web/public/`, catalog stills). Name layers; the critic and the code handoff both read
  layer names.
- Draw each breakpoint the project ships as its own frame (e.g. 390 and 1440 at minimum).
  The critic can only judge frames that exist.

## Plugin API traps that cost a round (USELOG 2026-10-15, multi-gen)

- `figma.createAutoLayout()` makes a frame with a **white fill**. Set `fills = []` on every
  container you create, or white text inside it disappears. It looks like missing content,
  not a fill bug.
- `setBoundVariableForPaint` can drop the paint's `opacity` back to 1, and instances may keep
  showing opaque paint even when the main component reads 0.05. For translucent colours,
  bind an **alpha variable** (e.g. `White-Alpha/*`) with paint opacity 1. Don't bind
  `Neutral/white` and rely on paint opacity. Screenshot an instance, not the main
  component, after binding.
- Families the MCP can't load (e.g. `SF Pro Display`; `SF Pro` loads) make any edit to
  those text nodes throw. Catch the load error, swap to the loadable sibling family, then
  set the characters.
- `detachInstance()` inside a loop over a list of instances invalidates the nodes after it:
  the IDs of nested children change, and the next `i.parent` throws "node does not exist".
  Detach one, re-query, repeat. Read `parent.name` before calling detach.
- A cloned auto-layout card keeps its **fixed** height. Rebuild its children and the new last
  row is clipped (a status card's footer buttons vanished; USELOG 2026-11-02). After refilling a
  clone, set `primaryAxisSizingMode = 'AUTO'` on it and on every auto-layout parent up to the
  panel, then re-anchor the panel (`y = screen.height - panel.height`).
- Adding a row to an existing list (Settings, a menu): clone a **sibling row** and swap its
  icon and text. Rebuilding the row by hand missed the icon slot, the gap and the font, and
  the critic blocked it twice (USELOG 2026-11-02). Clone the sibling with the same *shape* (a
  two-line row from a two-line row), then put any accessory it lacks (chevron) at the absolute x
  of the rows that already carry one — cloned groups can differ in width, and a 16 px inset left
  the chevron 6 px off the column (USELOG 2026-11-05).
- A batch edit that picks nodes by layer name must assert the match is the one you meant (count,
  and a distinguishing field such as the row's time). Two rows shared the name `(ready2)`, and a
  thumbnail swap meant for a new row overwrote an older row's photo on ten screens (USELOG 2026-11-05).
- More Plugin-API traps (image fills, theme previews, clones holding instances, variable fonts):
  `figma-gotchas.md`.
- A lookup that finds nothing must throw, not skip. `if (toast) …` let a screen named for a
  toast ship without one, and the script still returned ok (USELOG 2026-11-02).
- An overlay (sheet + scrim) cloned from an 852-tall frame into an 887-tall one keeps 852:
  resize it to the target frame and re-anchor the container, or two home indicators show.
- An instance replacing a node that sat inside a wrapper (`Overlay > Sheet`) must go into
  that same wrapper. `parent.children.indexOf()` of a deeper node is −1, so the instance
  lands at index 0, behind everything.
- Setting `layoutPositioning = 'ABSOLUTE'` on a child keeps the width it had as FILL. A grabber
  row taken out of a sheet whose padding was zeroed stayed 393 wide and drew the grabber 24 px off
  centre. Resize it after the switch, then check its centre against the sheet's (USELOG 2026-11-10).
- Before drawing an "image" variant of a sheet, look for a sheet that already carries an image
  (a campaign pop-up) and copy its header, not only the screen for the same event. An inset image card
  next to a full-bleed one reads as two patterns (USELOG 2026-11-10).

- Aligning a new accessory (switch, pill) to a column of chevrons: measure the **glyph**
  (`absoluteRenderBounds` of the vector), not the instance box. A chevron's 24 px box ends 10 px
  from the card edge but its glyph ends at 26, and the switch overshot the column by 16 (USELOG 2026-11-10).

- After `insertChild` of a cloned row into an auto-layout list, read every sibling's `y` back. Once the
  list did not reflow: the new row sat on top of the next one and the screen frame shrank (1337 → 1178).
  Nudging `itemSpacing` (+1 then back) on the list and its auto-layout parents forced the relayout
  (USELOG 2026-11-16).

- `setBoundVariableForPaint` on a placeholder paint (`{r:0,g:0,b:0}`) can keep rendering the placeholder: two of four arrow rings bound to a light hairline variable drew black (node data said bound; pixels said #000). Pass the variable's real colour as the base paint, and screenshot each bound stroke at 4–6× (USELOG 2026-12-11).
- `generate_image` (Figma AI) drops its new frame on the file's **first page**, not the page you
  work on. Download the full-res URL, key the plain background locally (flood-fill from the
  corners, soft edge), `upload_assets` the cut-out to the working page, then delete the raw frame.
  Ask for "isolated on plain pure white, generous padding, no glow" so the key is clean (USELOG 2026-12-11).
- Porting phone store screenshots to tablet: the wider screen crops the photo bigger and lower, so
  overlays kept at their phone corner anchors (×scale) landed on faces in 3 of 5 frames. Place each
  overlay (pop photo, arrow, prompt card) against its own new crop — move the photo, shrink the
  overlay — and check face clear + gap to the buttons. `rescale()` works on text whose font the
  MCP can't load (no font load needed); typing into it doesn't (USELOG 2026-12-10).
- Store screenshots must show the app in use (App Store 2.3.3) — over half the set as real UI, and on
  iPad an iPad layout, never phone UI scaled into a tablet bezel. Rebuild each screen at tablet points
  (1032×1376) from the app file's own nodes (auto-layout widths to full, grids to more columns, rails
  bleeding past the edge), then clone ×1.5 to export (`get_screenshot` caps at 1×) and
  `upload_assets` onto a rect in the device screen. Keep the whole device in canvas so CTA/tab bar
  show; one device size across the set. Check the copy matches the picture (style chip vs photo,
  chat reply vs image) and hide phone-only bits inside instances (grabber) (USELOG 2026-12-10).
  Then zoom: a whole screen inside the bezel reads too small — crop status bar/header/tab bar and show
  the UI at ~1.5–1.7× (viewport ≈ 600–700 pt wide on a 1032 pt iPad; 1.15–1.25× was still "too small")
  so the content runs edge to edge. Zoom exposes hard-edged background blurs and gradient rects — hide
  them. Reuse the phone set's photos; ship the screen as an editable frame the user can paste into the
  template, not only a flat PNG (they asked to edit it themselves). Build that viewport as its
  own frame — horizontal cropping cuts full-width rows — size the export frame to the scaled content
  (a 1 px gap shows as an edge line), and check nothing (CTA, faces in rails) sits on the screen edge.
  Each screen must prove its headline (a picker under "AI Photo Generator" was "UI không liên
  quan" → result screen) (USELOG 2026-12-10).

## Restyling one component across many frames

When the job is "make X look like the approved Y everywhere" (e.g. old CTAs → the new
primary style):
- Copy fills, strokes and effects from the approved reference node, per theme — never retype
  the values.
- If the target is smaller than the reference (a header pill copied from a full-width CTA),
  scale the shadow **alpha** as well as offset and blur, and check it against the taste cap.
  Shrinking only the geometry left a 0.75-alpha glow on a 32 px pill (USELOG 2026-10-14).
- Restyle the whole action group, not just the one node. Check the labels and fonts of
  sibling buttons too. Legacy frames may still use an old typeface: one project's token screens
  were in Manrope, and fixing only the primary left one group in two fonts, which cost a
  round.

## Capture for the critic

Pass `fileKey` and the frame `nodeId`s (one per breakpoint/state). Nothing else is needed —
the critic pulls screenshots and node data itself.

`get_screenshot` can return a **cached render** right after an edit: the image shows the old
copy or colour even though the node data has changed. If a self-check screenshot doesn't
match what the script returned, request it again with a different `maxDimension` (for
example 790 instead of 800). Tell the critic to do the same in the brief. (USELOG 2026-10-15,
ED-02a: the first re-check after the fix showed the old AI line and the grey chevron.)

## What doesn't carry over from web

Hover, drag, motion and reduced-motion can't be judged — prototype interactions don't run
through MCP. Say so at hand-off. Rules tagged `[live]` are skipped; so are `[web]`/`[desktop]` when the frames are an app, and `[app]` when they are web.

## Handoff to code

When the Figma design is approved and the user wants it built:
- Load `figma-design-to-code` before `get_design_context`, then build on the **web-app** or
  **landing** surface — same loop, the critic now judges the coded page.
- Ask the critic, in that round, to compare against the approved frames (pass the nodeIds as
  reference) — drift from the approved design is a blocker unless the user asked for it.
- If the components map 1:1, offer Code Connect (`figma-code-connect`) so the next handoff is
  cheaper.

The reverse (existing page → Figma, e.g. to iterate on design before coding) uses
`figma-generate-design`.

## Reskinning a whole flow into another product's design language (USELOG 2026-10-26)

- Read the target product first and build a small local kit from **its own** pieces (its sheet,
  button, field, 3D art set, background) before touching any screen. Redrawing them by hand drifts.
- Rebuild each screen **inside the existing main component** (clear children, rebuild) so its node
  ID is kept: every instance in the flow diagrams updates and connector arrows stay attached.
  Instances whose main component was deleted from the file (`getMainComponentAsync()` resolves to
  a node with no page) can't be edited that way: detach, then rebuild the frame.
- A `use_figma` call that throws is rolled back **entirely**. After an error, re-read the canvas
  before assuming the screens built before the throw are there.
- Guard label setters: some variants have no text (a button's Loading state).
- A TEXT component property's default leaks into variants meant to be empty (an empty OTP cell
  showed the default digit "4"). On such variants, unbind the property and leave the text empty.
- `resize()` on an auto-layout frame you want to hug resets it to FIXED (a column collapsed to
  10px): set `primaryAxisSizingMode = 'AUTO'` again after every resize.
- Brief the critic with the product's reference screens. Its blockers here were reference drift
  (rows and cards the original Settings had) and 36px buttons under the 44pt tap target.

- `figma.subtract/union` returns a BOOLEAN_OPERATION that drops the source fills (renders grey) — re-apply/bind fills on the result right after (AIP918 ticket notches, 2026-12-12).

- Plugin API: `layoutAlign MAX/STRETCH` does nothing on a child of a horizontal auto-layout (it keeps hugging). Right-align = wrap in a FILL row with `primaryAxisAlignItems MAX`; stretch = `layoutSizingHorizontal=FILL`. Shared Figma seat rate-limits parallel agents: build from a data-driven function library, 1–2 rows per call (~10 calls for 38 screens), critic ≤ 8 calls per round (AIP918, 2026-12-12).
- Widening a cloned card (phone → iPad): `resize()` of a frame re-applies its children's constraints, so a child with CENTER/MAX that you already placed moves again by Δw/2, Δh (a hero title landed 136 px below the card). Resize containers first, place constrained children last — or set their constraints to MIN/MIN before (Lensie iPad hero, 2026-12-14).
- Stroked auto-layout children (chips): `strokesIncludedInLayout=false`, or stroked and unstroked siblings differ in height by 2×stroke (AIP918 16, 2026-12-13).
