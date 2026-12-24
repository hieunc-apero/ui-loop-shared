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

Stories and more traps: `figma-gotchas.md` (index at the end of this file).

- `figma.createAutoLayout()` makes a frame with a **white fill**. Set `fills = []` on every
  container you create, or white text inside it disappears.
- Binding a paint: pass the variable's **real colour** as the base paint (a black placeholder
  can keep rendering black); for translucent colours bind an alpha variable with paint opacity 1
  or use node opacity — binding drops paint `opacity`. Screenshot an instance at 4–6×, not the
  main component (merged from USELOG 2026-10-15, 2026-11-20, 2026-11-22, 2026-12-11).
- Families the MCP can't load (e.g. `SF Pro Display`) make edits to those text nodes throw:
  catch, swap to the loadable sibling family, then set the characters. `rescale()` needs no
  font load (USELOG 2026-12-10).
- `detachInstance()` in a loop invalidates the later nodes: detach one, re-query, repeat.
- Hug sizing: a cloned card keeps its fixed height, and `resize()` resets a hugging frame to
  FIXED. After refilling a clone or any resize, set `primaryAxisSizingMode = 'AUTO'` on it and
  each auto-layout parent, then re-anchor the panel (merged from USELOG 2026-10-26, 2026-11-02).
- `resize()` of a frame re-applies its children's constraints (CENTER/MAX children move again):
  resize containers first, place constrained children last (USELOG 2026-12-14).
- Adding a row to a list: clone a **sibling row of the same shape** and swap icon + text; put a
  missing accessory at the absolute x of the rows that carry one (USELOG 2026-11-02, 2026-11-05).
- A batch edit that picks nodes by layer name asserts the match (count + a distinguishing
  field); a lookup that finds nothing **throws**, never skips (USELOG 2026-11-02, 2026-11-05).
- A `use_figma` call that throws is rolled back **entirely**: re-read the canvas before
  assuming earlier screens exist (USELOG 2026-10-26).
- `generate_image` drops its frame on the file's **first page** (USELOG 2026-12-11).
- Store screenshots / phone → tablet ports: real app UI rebuilt at tablet points, never phone
  UI scaled; re-place overlays against the new crop (USELOG 2026-12-10).
- Budget MCP calls: several screens per `use_figma`, a helper library, critic ≤ 8 calls a round.

## Restyling one component across many frames

When the job is "make X look like the approved Y everywhere":
- Copy fills, strokes and effects from the approved reference node, per theme — never retype.
- Smaller target than reference: scale the shadow **alpha** too, and check the taste cap
  (USELOG 2026-10-14).
- Restyle the whole action group: sibling labels and fonts too (legacy frames may use an old
  typeface).

## Capture for the critic

Pass `fileKey` and the frame `nodeId`s (one per breakpoint/state). Nothing else is needed —
the critic pulls screenshots and node data itself.

`get_screenshot` can return a **cached render** right after an edit. If a self-check screenshot
doesn't match what the script returned, request it again with a different `maxDimension` (790
instead of 800). Tell the critic to do the same in the brief (USELOG 2026-10-15).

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

## Gotchas — open `figma-gotchas.md` at the section when the work touches its topic

| Section in `figma-gotchas.md` | Open when |
|---|---|
| (top list) | cloning screens, copying images/fonts, re-anchoring sheets, Android ports |
| Binding paints to variables | binding or recolouring paints, translucent fills |
| Text, fonts and instances (stories) | unloadable fonts, detaching instances, white auto-layout fills |
| Rows, lists and columns | adding/aligning rows, accessories, chevron columns, list reflow |
| Sheets, overlays and wrappers | moving overlays between frames, replacing nodes in wrappers, image sheets |
| Layout API quirks | absolute positioning, `layoutAlign`, stroked chips, boolean ops |
| Figma AI images | `generate_image`, keying a background |
| Store screenshots and tablet ports | store screenshots, phone → iPad/tablet |
| Restyling stories | restyling one component across many frames |
| Capture: cached render story | a screenshot doesn't match the node data |
| Reskinning a flow into another product's design language | redrawing a flow in another product's skin |
| Call budget and seats | big builds, parallel agents, plan/seat limits |
| Pulling images out of a Figma fold for code | exporting assets for code |
| Motion timelines | keyframing layers, loops, loading and reveal animations |
| Connectors / arrows out of a stack of buttons (bold lines before the moved sections) | wiring flow arrows |
