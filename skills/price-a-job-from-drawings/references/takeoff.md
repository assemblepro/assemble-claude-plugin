# Measuring drawings in Assemble

## Before you measure

- Look first: `get_page_image` (use `crop` to zoom) and `get_page_text` for room names, tags and dimensions.
- **Coordinates.** A `crop` is given in pixels of the full sheet image. Points you pass alongside a crop are pixels of the *cropped* image. Mixing these up puts shapes off the plan, so check the returned preview image every time.
- **One trade per sheet copy.** Ask the user to duplicate the sheet in the app once per trade and rename each copy (for example "A-101 Ground Floor: Drywall"). Find the copies with `list_drawings`, check each has a scale, and measure each trade only on its copy.

## Which tool

| Measuring | Tool | Notes |
|---|---|---|
| Room floor area | `preview_detect_room` | One point inside the room; name it after the room label |
| Walls, runs, skirting, fascia | `preview_measurements` (lines or polylines) | Add `height` to turn length into wall area |
| Slabs, decks, roofs | `preview_measurements` (areas or rectangles) | `depth` gives volume; `pitch` ("30" or "6:12") adjusts roof area |
| Doors, windows, fixtures | `preview_count_text` | Counts printed tags such as "D1". Crop to leave out schedules and legends |

Measure into the template's groups (`group_id` or `group_name`) so quantities land on the right estimate rows. Name shapes clearly ("North wall", "Bedroom 2"). Assemble snaps points to the drawing's linework; check the preview image before applying.

## Batch to save calls

- Put every shape for one group on one sheet in a single `preview_measurements` call (up to 200 shapes, 500 points each). Don't make one call per shape.
- Pass `height`, `depth` and `pitch` on every call into a group. If you leave them out, a shape copies dims from another shape in the same group on that sheet, which can mix pitched and unpitched areas.

## Current limits (check after server updates)

These are true of the Assemble connector today. Work around them as described, and tell the user when you hit one.

- **A group's type is fixed by its first shape.** An area group won't take lines and a line group won't take areas. Decide each group's type before its first measurement. For wall finishes (tiling, painting), use lines with a `height`, and create the group with a line first.
- **No edit or delete of existing measurements.** To fix a shape, tell the user which one (group, sheet, name) and ask them to delete or edit it in the app. Never add a duplicate to "correct" a total.
- **Shape ids aren't listed per group.** `get_quantities` gives group totals only. Name shapes clearly so the user can find them in the app.
- **Open sheets don't refresh.** Shapes you add appear when the sheet is next opened or saved. Tell the user to reload the sheet before checking.
- **Line styles aren't visible to you.** You see an image, not fills, dashes or layers. If wall types are shown by colour, hatch or dash, ask the user which is which rather than guessing.
