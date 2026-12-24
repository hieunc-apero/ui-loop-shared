# Figma gotchas — read when cloning screens, copying images/fonts, or re-anchoring sheets

Moved out of `figma.md` (size cap) and grown by topic. Each line is a trap that cost a round.

- Copying "the picture this screen shows": an image node can stack several image fills; the visible one is the LAST
  visible fill in `fills`, not the first. Taking `fills[0]` put a hidden, different photo on every notification thumbnail
  (USELOG 2026-11-05). Screenshot the copy next to the source before calling it matched.
- Don't judge a light-theme frame from an instance dropped into a temporary frame on the page: the
  instance can resolve variables to the dark mode and render a dark body. Screenshot the component
  itself (`node.screenshot()`) before calling a theme bug (USELOG 2026-11-05).
- A clone of a component that holds instances shows an **empty instance subtree inside the same
  script**: `findAll` on the clone returned 0 texts, so overrides silently did nothing (the first
  try threw on a null lookup and rolled back). Clone in one `use_figma` call, return the ids, set
  the instance overrides in the next call (USELOG 2026-11-06).
- Copying `fontName` from another node can throw `"wdth" is not a valid variation setting` when the
  target font has different axes. Pass `{family, style}` only, never the whole object (USELOG 2026-11-06).
- Hiding a button inside a bottom sheet shrinks the sheet from the bottom, so it floats above the
  screen edge with the page showing underneath (critic blocker, USELOG 2026-11-06). After any change
  to a sheet's content, re-anchor it: `sheet.y = screen.height - sheet.height`.
- A mask clips only the layers ABOVE it in its group. Grouping `[content, mask]` (mask last) left a
  blurred sheen spilling past a ticket's cut-outs; invisible over a busy wallpaper, a grey haze once the
  card sat on a black Dynamic Island (USELOG 2026-11-09). After `figma.group`, `g.insertChild(0, mask)`.
- Dynamic Island mocks cloned from an existing frame can be off-centre: measure the island centre (196.5
  in a 393 frame) and the camera zone (≈ x 134–259, y 11–48) before placing content (USELOG 2026-11-09).
- Placing a new block in a section the user is editing live: re-read the section's children right before
  `y = …` and go below the lowest one. A minimal block computed from a list read a minute earlier landed on an
  item the user had just added (critic blocker, USELOG 2026-11-09).
- Setting `x` on a child of an auto-layout frame does nothing (the layout re-places it) and the script still
  returns ok. To space nodes inside auto-layout columns, change the column's alignment (`counterAxisAlignItems`)
  or widths, then read positions back from the node tree (USELOG 2026-11-09: a "fixed" tracker stayed 107/88/107).
- A new section placed "next to" an existing one can land on the user's loose scratch nodes on the page. Before
  setting its x/y, test its box against every page child's absoluteBoundingBox and move it to free space (USELOG 2026-11-09).
- Use the product's real logo for icons from the first build (Android small icon = a one-colour glyph cut from the
  wordmark if no logomark exists); a placeholder sparkle got a "thay logo thật vào" (USELOG 2026-11-09).
- An image uploaded as **WebP** through `upload_assets` is accepted (hash returned, fill set) but renders blank in
  screenshots. Convert to JPG/PNG before uploading (a before/after card stayed empty for two self-checks).
- A gradient **alpha mask** (`isMask`) meant to fade a photo into its card did not fade in renders, even with
  `maskType='ALPHA'`. Put a gradient overlay in the card's sampled colour on top of the photo instead.
- A copied auto-layout chip's x is computed before it hugs its text: re-anchor right-aligned chips after the text is
  set (`x = parent.width - inset - width`), or the chip runs off the tile edge.
- Glyphs typed from memory as SVG paths can render as a broken shape that neither the self-check nor the critic
  notices at 1× (a "wrench" came out as a bent stroke; the user caught it). Take icon paths from a real set (Lucide,
  Solar, the codebase), and zoom every new glyph at 2× (`node.screenshot({scale:2})`) before the critic round.
- Porting an iOS frame to Android by cloning carries iOS geometry with it. Re-anchor everything, not just the frame
  size: content column and cards to the new width (FILL, no half-pixel x), bottom-anchored items (terms, pinned CTA)
  to the new bottom inset, the iOS home indicator inside shared sheets hidden per Android placement. Put the Android
  status bar on the top layer with no fill (edge-to-edge), above any scrim you add. Tap targets ≥ 48 dp.

## Pulling images out of a Figma fold for code

- `get_screenshot` renders at the node's 1× size whatever `maxDimension` says (a 141 px tile stays 141 px). For web
  assets call `download_assets` with `defaultScale: 3`: it returns the 3× export and the raw source images of the subtree
  (USELOG 2026-11-17).
- Ids inside an instance (`I123:4;567:8`) are refused by `get_screenshot` / `download_assets`; the part after the last
  `;` is the main component's own node — export that.
- Crop parts from the 3× export by the metadata's x/y/w/h × 3 and give the crop its own rounded alpha mask, so the
  frame's background colour never shows in the corners on a page of another colour.

- **Re-colouring a cloned paint with `{...paint, color}` keeps its `boundVariables`.** The variable still wins, so the
  main component can look right while an instance in another mode resolves to another colour (an icon showed purple in the
  component and `#f5f5f5` in the screen). Drop `boundVariables` from the paint, and from gradient stops, when you mean a fixed
  colour. Also check `instance.boundVariables.componentProperties`: a variant prop such as `Mode` can be bound to a library variable.

- **Resizing a main component's height does not reach every instance.** Instances placed in wrap/auto-layout rows kept
  36/39 px after both chip components were set to 44 px, and a verify round failed on it. After changing a component's
  size, walk its instances, set `layoutSizingVertical = 'FIXED'` + `resize(w, h)`, and read the heights back
  (USELOG 2026-11-20).
- **Fix token contrast before drawing many frames.** White labels on a bright orange primary (3.1:1) and light-grey
  captions (2.7:1) failed across a whole 97-frame file; the fix was token values + a page-wide pass that rebinds text by
  its background. Compute the 4–5 text/background pairs of a new palette first (USELOG 2026-11-20).
- **Colour options across many frames = variable modes.** Add one mode per option to the colour collection and set it as
  the explicit mode on cloned sample frames; the pick then rolls out to every frame with one `setExplicitVariableModeForCollection`
  each. Raw paints (gradient fades, translucent fills) don't follow — recolour them in the same pass (USELOG 2026-11-20).
- **Decor across many frames: place by measured free space, not fixed coordinates.** One fixed-coordinate set pasted on
  every frame put confetti on titles and a cloud under paywall copy (critic, 6 blockers). Collect the boxes of every text,
  instance and filled/stroked node, place each piece only where it clears them by ≥ 8 px, behind content, ≤ 4 per frame,
  and avoid 3+ pieces on one baseline (USELOG 2026-11-20).
- **`vectorPaths` accepts only M, L, C, Q and Z.** An `H`/`V` command ("Invalid command at H") throws, and the whole
  `use_figma` call rolls back, so a 6-screen batch was lost and resent. Write every segment as `L x y` (USELOG 2026-11-20).
- **An icon helper fed a name missing from its SVG map draws nothing and still returns ok.** A CTA kept an empty
  `icon/mic` slot until the critic noticed. Make the lookup throw on an unknown key, because each `use_figma` call
  redeclares its own icon map and it drifts between calls (USELOG 2026-11-20).
- **A 90-frame build drifts when every call redeclares its helpers.** Store the helper library once as a text node on a
  `_lib` page and load it at the top of each call with `await new (Object.getPrototypeOf(async function(){}).constructor)(node.characters)()`
  (eval works in the sandbox). Bake the 48 dp hit area, centred sheet grabber and one toast recipe into those helpers from
  the start: retrofitting them afterwards made captions 12 px taller and pushed a hint card over the mic (USELOG 2026-11-22).
- **A huge OUTSIDE stroke does not draw a spotlight scrim.** A 1200 px stroke round a hole rendered nothing. Use
  `figma.subtract([fullRect, hole])` and fill the result (USELOG 2026-11-22).
- **A batch swap that replaces an image with a wrapper changes every later lookup.** After photos became
  `Scene/…` frames holding the mascot, a resize pass that looked for direct children found 0 and reported ok; search
  descendants (`findAll`) and assert the count. A rule keyed on row text ("Order your usual") also matched a whole
  screen and swapped its centre avatar for a list tile — scope such passes by parent (row frames only), and set x/y on
  anything inserted into a non-auto-layout parent or it lands at (0,0) (USELOG 2026-11-22).
- **Swapping in a bigger subject moves the face.** Recompute every overlay stack against the new chin line (Loqui: a
  mascot 1.3× the old photo dropped the chin 50 px under three captions) (USELOG 2026-11-22).

- Progress rings: a stroked ELLIPSE with arcData draws the pie radii to the centre and covers the label — use a filled ellipse with `arcData.innerRadius` (donut) and put the text last. (Loqui 22/11)
- In `findAll` predicates, `n.findOne`/`n.findAll` throw on TEXT nodes — guard with `'children' in n`. A throwing script rolls back the whole call.
- Before building a multi-section app, write the mock-data ledger (streak, badges, scores, dates) once and reuse it; ledger drift was most of a 9-blocker critic round.
- Place frame captions/annotations last, after every resize and restack; captions placed early drift when a frame grows or a row moves.
- Recolouring a subset: target the exact nodes (by name/label) or hit-test the background under each node — never climb N parents and recolour everything inside (Tala 23/11 turned tabs/buttons orange).

- **Copy sweeps miss nested instance text.** A find-and-replace over `findAll`/`findAllWithCriteria` left a button label inside a nested instance unchanged; the user found it. After any text sweep, verify with a manual recursive walk over `children` with `figma.skipInvisibleInstanceChildren = false`, and grep the result for every old string (USELOG 2026-12-03, Lensie referral "Try again").
- **Recolouring paints bound to variables.** `Object.assign({}, paint, {color})` keeps `boundVariables`, so the node still renders the variable's colour; about 1,400 paints in a dark→light recolour stayed white (chevrons, labels, status bar). Delete `boundVariables` from the paint you write. Map from the **dark twin's stored colour** (walk the light and dark trees in parallel). Never map from the light node's current colour: a second pass re-maps colours that are already mapped (black text became grey). Setting `fills` on TEXT works without loading the font. To load a font that has `variationSettings`, pass `{family, style}` only, or the load throws.
- **Syncing a stale light twin from its dark source:** keep each light COMPONENT node, so its instances survive, and swap its contents:
  1. Remove its children.
  2. Copy the frame props and `clone()` the dark children in.
  3. Swap nested instances from dark components to their light twins (`swapComponent`, with a dark→light id map).
  4. Recolour.
  Loose frames and notes in the section: replace them with fresh clones of the dark ones, and recolour only the screen frames, not the section labels.

- **Connectors (USELOG 2026-12-15, Lensie input-filter flow).** A connector cloned from a template in *another* section kept a bounding box spanning both sections (10,000+ px) on some edges, and the section screenshot rendered at that size; switching type didn't help. Delete and re-clone from a connector already behaving in the target section. The ELBOWED router leaves a start magnet with a ~30 px stub, so an arrow starting on a button that sits < 40 px from the frame edge turns up *inside* the frame. Start such arrows on the frame's own RIGHT magnet (level with the button) or a button with room. `position` endpoints get no stub at all: the vertical ran exactly on the frame edge. Read `width`/`x` back after each wiring, and judge edge clearance from those numbers, not from a scaled crop (crops were off by ~25 px).
- **Arrows out of a stack of buttons:** a connector from a button's BOTTOM crosses the buttons below it; from RIGHT to a far chip it runs its horizontal leg across the next screen. Give each button its own destination chip placed just right of the screen's gutter (chip.x = frame right + ~44, stacked under the row), connect button RIGHT → chip LEFT (elbowed) so the trunk stays in the gutter; the last text link ("No thanks") goes out BOTTOM. Connector labels default to near-black on dark canvases — set white Semi Bold 15.

## Moved from `figma.md` (size cap, 2026-12-23)

Each section below is the full text of a rule whose core line stays in `figma.md`, or a rule demoted from it.
`figma.md` lists these sections in its Gotchas index.

## Binding paints to variables

Merged from four rules (USELOG 2026-10-15, 2026-11-20, 2026-11-22, 2026-12-11); the core line in `figma.md` keeps the principle.

- `setBoundVariableForPaint` can drop the paint's `opacity` back to 1, and instances may keep showing opaque paint even
  when the main component reads 0.05. For translucent colours, bind an **alpha variable** (e.g. `White-Alpha/*`) with
  paint opacity 1. Don't bind `Neutral/white` and rely on paint opacity. Screenshot an instance, not the main component,
  after binding (USELOG 2026-10-15, multi-gen). For translucent scrims/glows, node opacity or an unbound paint also works
  (USELOG 2026-11-22).
- **Bind a paint with its real colour as the base, not black.** `setBoundVariableForPaint({type:'SOLID',color:{r:0,g:0,b:0}}, …)`
  rendered one Button/Secondary instance black although its binding and mode resolved to pink; rebinding with the variable's
  actual value as the base colour fixed it. Write helpers that read `variable.valuesByMode[mode]` for the base (USELOG 2026-11-20).
  Again later: two of four arrow rings bound to a light hairline variable drew black (node data said bound; pixels said #000).
  Pass the variable's real colour as the base paint, and screenshot each bound stroke at 4–6× (USELOG 2026-12-11).

## Text, fonts and instances (stories)

- Families the MCP can't load (e.g. `SF Pro Display`; `SF Pro` loads) make any edit to those text nodes throw. Catch
  the load error, swap to the loadable sibling family, then set the characters. `rescale()` works on text whose font the
  MCP can't load (no font load needed); typing into it doesn't (USELOG 2026-12-10).
- `detachInstance()` inside a loop over a list of instances invalidates the nodes after it: the IDs of nested children
  change, and the next `i.parent` throws "node does not exist". Detach one, re-query, repeat. Read `parent.name` before
  calling detach.
- `figma.createAutoLayout()`'s white fill looks like missing content, not a fill bug: white text inside it disappears.

## Rows, lists and columns

- A cloned auto-layout card keeps its **fixed** height. Rebuild its children and the new last row is clipped (a status
  card's footer buttons vanished; USELOG 2026-11-02). After refilling a clone, set `primaryAxisSizingMode = 'AUTO'` on it
  and on every auto-layout parent up to the panel, then re-anchor the panel (`y = screen.height - panel.height`).
  `resize()` on an auto-layout frame you want to hug resets it to FIXED (a column collapsed to 10px): set
  `primaryAxisSizingMode = 'AUTO'` again after every resize (USELOG 2026-10-26). (Core line merged from both.)
- Adding a row to an existing list (Settings, a menu): clone a **sibling row** and swap its icon and text. Rebuilding the
  row by hand missed the icon slot, the gap and the font, and the critic blocked it twice (USELOG 2026-11-02). Clone the
  sibling with the same *shape* (a two-line row from a two-line row), then put any accessory it lacks (chevron) at the
  absolute x of the rows that already carry one — cloned groups can differ in width, and a 16 px inset left the chevron
  6 px off the column (USELOG 2026-11-05).
- A batch edit that picks nodes by layer name must assert the match is the one you meant (count, and a distinguishing
  field such as the row's time). Two rows shared the name `(ready2)`, and a thumbnail swap meant for a new row overwrote
  an older row's photo on ten screens (USELOG 2026-11-05).
- A lookup that finds nothing must throw, not skip. `if (toast) …` let a screen named for a toast ship without one, and
  the script still returned ok (USELOG 2026-11-02).
- Aligning a new accessory (switch, pill) to a column of chevrons: measure the **glyph** (`absoluteRenderBounds` of the
  vector), not the instance box. A chevron's 24 px box ends 10 px from the card edge but its glyph ends at 26, and the
  switch overshot the column by 16 (USELOG 2026-11-10). (Demoted.)
- After `insertChild` of a cloned row into an auto-layout list, read every sibling's `y` back. Once the list did not
  reflow: the new row sat on top of the next one and the screen frame shrank (1337 → 1178). Nudging `itemSpacing` (+1 then
  back) on the list and its auto-layout parents forced the relayout (USELOG 2026-11-16). (Demoted.)

## Sheets, overlays and wrappers

Demoted from `figma.md`.

- An overlay (sheet + scrim) cloned from an 852-tall frame into an 887-tall one keeps 852: resize it to the target frame
  and re-anchor the container, or two home indicators show.
- An instance replacing a node that sat inside a wrapper (`Overlay > Sheet`) must go into that same wrapper.
  `parent.children.indexOf()` of a deeper node is −1, so the instance lands at index 0, behind everything.
- Before drawing an "image" variant of a sheet, look for a sheet that already carries an image (a campaign pop-up) and
  copy its header, not only the screen for the same event. An inset image card next to a full-bleed one reads as two
  patterns (USELOG 2026-11-10).

## Layout API quirks

- Setting `layoutPositioning = 'ABSOLUTE'` on a child keeps the width it had as FILL. A grabber row taken out of a sheet
  whose padding was zeroed stayed 393 wide and drew the grabber 24 px off centre. Resize it after the switch, then check
  its centre against the sheet's (USELOG 2026-11-10). (Demoted.)
- `layoutAlign MAX/STRETCH` does nothing on a child of a horizontal auto-layout (it keeps hugging). Right-align = wrap in
  a FILL row with `primaryAxisAlignItems MAX`; stretch = `layoutSizingHorizontal=FILL` (USELOG 2026-12-12). (Demoted.)
- Widening a cloned card (phone → iPad): `resize()` of a frame re-applies its children's constraints, so a child with
  CENTER/MAX that you already placed moves again by Δw/2, Δh (a hero title landed 136 px below the card). Resize
  containers first, place constrained children last — or set their constraints to MIN/MIN before (USELOG 2026-12-14).
- Stroked auto-layout children (chips): `strokesIncludedInLayout=false`, or stroked and unstroked siblings differ in
  height by 2×stroke (USELOG 2026-12-13). (Demoted.)
- `figma.subtract/union` returns a BOOLEAN_OPERATION that drops the source fills (renders grey) — re-apply/bind fills on
  the result right after (USELOG 2026-12-12). (Demoted.)

## Figma AI images

- `generate_image` (Figma AI) drops its new frame on the file's **first page**, not the page you work on. Download the
  full-res URL, key the plain background locally (flood-fill from the corners, soft edge), `upload_assets` the cut-out to
  the working page, then delete the raw frame. Ask for "isolated on plain pure white, generous padding, no glow" so the
  key is clean (USELOG 2026-12-11).

## Store screenshots and tablet ports

- Porting phone store screenshots to tablet: the wider screen crops the photo bigger and lower, so overlays kept at their
  phone corner anchors (×scale) landed on faces in 3 of 5 frames. Place each overlay (pop photo, arrow, prompt card)
  against its own new crop — move the photo, shrink the overlay — and check face clear + gap to the buttons (USELOG 2026-12-10).
- Store screenshots must show the app in use (App Store 2.3.3) — over half the set as real UI, and on iPad an iPad
  layout, never phone UI scaled into a tablet bezel. Rebuild each screen at tablet points (1032×1376) from the app file's
  own nodes (auto-layout widths to full, grids to more columns, rails bleeding past the edge), then clone ×1.5 to export
  (`get_screenshot` caps at 1×) and `upload_assets` onto a rect in the device screen. Keep the whole device in canvas so
  CTA/tab bar show; one device size across the set. Check the copy matches the picture (style chip vs photo, chat reply
  vs image) and hide phone-only bits inside instances (grabber) (USELOG 2026-12-10).
  Then zoom: a whole screen inside the bezel reads too small — crop status bar/header/tab bar and show the UI at
  ~1.5–1.7× (viewport ≈ 600–700 pt wide on a 1032 pt iPad; 1.15–1.25× was still "too small") so the content runs edge to
  edge. Zoom exposes hard-edged background blurs and gradient rects — hide them. Reuse the phone set's photos; ship the
  screen as an editable frame the user can paste into the template, not only a flat PNG (they asked to edit it
  themselves). Build that viewport as its own frame — horizontal cropping cuts full-width rows — size the export frame to
  the scaled content (a 1 px gap shows as an edge line), and check nothing (CTA, faces in rails) sits on the screen edge.
  Each screen must prove its headline (a picker under "AI Photo Generator" was flagged as unrelated UI → result screen)
  (USELOG 2026-12-10).

## Restyling stories

- Shrinking only the geometry of a shadow copied from a full-width CTA onto a header pill left a 0.75-alpha glow on a
  32 px pill (USELOG 2026-10-14).
- Legacy frames may still use an old typeface: one project's token screens were in Manrope, and fixing only the primary
  left one group in two fonts, which cost a round.

## Capture: cached render story

- USELOG 2026-10-15: the first re-check after the fix showed the old AI line and the grey chevron although the node data
  had changed; a different `maxDimension` fetched the fresh render.

## Reskinning a whole flow into another product's design language (USELOG 2026-10-26)

Demoted from `figma.md`; its rollback and hug-sizing lines keep a core line there.

- Read the target product first and build a small local kit from **its own** pieces (its sheet, button, field, 3D art
  set, background) before touching any screen. Redrawing them by hand drifts.
- Rebuild each screen **inside the existing main component** (clear children, rebuild) so its node ID is kept: every
  instance in the flow diagrams updates and connector arrows stay attached. Instances whose main component was deleted
  from the file (`getMainComponentAsync()` resolves to a node with no page) can't be edited that way: detach, then
  rebuild the frame.
- A `use_figma` call that throws is rolled back **entirely**. After an error, re-read the canvas before assuming the
  screens built before the throw are there.
- Guard label setters: some variants have no text (a button's Loading state).
- A TEXT component property's default leaks into variants meant to be empty (an empty OTP cell showed the default digit
  "4"). On such variants, unbind the property and leave the text empty.
- `resize()` on an auto-layout frame you want to hug resets it to FIXED (a column collapsed to 10px): set
  `primaryAxisSizingMode = 'AUTO'` again after every resize.
- Brief the critic with the product's reference screens. Its blockers here were reference drift (rows and cards the
  original Settings had) and 36px buttons under the 44pt tap target.

## Call budget and seats

- **Budget MCP calls** (merged from the seat call-cap rule and USELOG 2026-12-12). The Figma MCP seat has a call cap: a
  38-frame build plus per-frame screenshots ran it out, and the critic then saw 2 frames (NOT REVIEWED). A shared seat
  also rate-limits parallel agents. Build from a data-driven function library, several screens (1–2 rows) per
  `use_figma` (~10 calls for 38 screens); self-check with one high-res section screenshot per row instead of one per
  frame; critic ≤ 8 calls per round, given row screenshots (or exported PNGs) instead of a nodeId list.
- **A file owned by a Starter-plan team cuts the MCP off after a short burst** ("tool call limit on the Starter plan"):
  reads may work again a minute later, writes keep failing. Check `whoami` for the plan that owns the file before
  promising to draw there; build in a new file under a plan where the user has a Full seat on a paid tier and tell the user
  to copy the page across (USELOG 2026-11-20, 97-screen redesign).

## Motion timelines (keyframes through `use_figma`)

- Reassigning a node's `effects` silently drops its effect keyframes: set the static value first, the track last, then
  read back `Object.keys(node.manualKeyframeTracks)` (USELOG 2026-12-24).
- `PATH_TRIM_*` is refused on closed shapes: end the path ~0.8 px before its start (USELOG 2026-12-24).
- The canvas shows the resting state, not t=0. A trimmed rim renders full there: add a partial "still only" copy whose
  `OPACITY` track is 0 throughout (USELOG 2026-12-24).
- A wait of unknown length = a seamless loop + a one-shot reveal that starts on the loop's first frame. Prove the seam:
  PSNR of last vs first frame above that of two neighbouring mid-loop frames (USELOG 2026-12-24).
- A light circling a tall rounded rect by rotating an angular gradient at constant degrees drifts on the long sides and
  surges at the corners: keyframe `ROTATION` from arc length, ~48 linear keys per lap (USELOG 2026-12-24).
- `INNER_SHADOW` on a round frame scaled by keyframes slides off its edge and goes flat. Tint glass with a child ellipse
  and a radial gradient; keep `GLASS` refraction moderate (≈ .6, depth 20) so faces stay clean (USELOG 2026-12-24).
- The native `GLASS` effect always shows its layer's outline. For a liquid surface with no shape, write a shader effect
  (`figma-shaders`; import it as `<id>/<version>`). `export_video` does not draw shaders: compute the frames with the same
  maths and place them as an image sequence with stepped `OPACITY` keys (USELOG 2026-12-24).
