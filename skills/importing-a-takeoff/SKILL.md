---
name: importing-a-takeoff
description: Loads a large takeoff prepared elsewhere (by another tool, script or agent) into an Assemble project in one call, from JSON, CSV or a list of groups and shapes, then checks the totals. Use when someone says "upload my takeoff", "import these measurements", "load this JSON into Assemble", or has hundreds of groups or shapes to add at once.
license: MIT
---

# Import a prepared takeoff

One `preview_takeoff_import` call loads every group on every sheet. Don't loop over `preview_measurements`.

1. `get_workspace_info`, then `list_drawings` for the project's page ids and scales. Every target sheet needs a scale: set missing ones with `preview_page_scale` first.
2. Build one request. See [references/import-format.md](references/import-format.md) for the shape of it.
   - One entry per group: `name` (or `group_id`), optional `category`, `color`, and default `height`, `depth`, `multiplier`, `pitch`.
   - Each shape gives its `page_id`, `type` (line, polyline, polygon, rectangle, count) and `points`. Shapes can override the group's dimensions.
   - Set `coords`: `image_px` for pixels of the full sheet image, or `pdf_pt` for PDF points of the unrotated page (origin top-left, y down), as PyMuPDF and pdfplumber report them.
   - A group holds one kind of shape. An empty existing group takes whichever kind you send.
3. Preview first, unless the user said to go ahead: the preview lists totals per group and per sheet, with no images. Show the user that table, then `apply_change`. With permission, pass `apply_now: true` to do it in one call.
4. Limits per call: 20,000 shapes and 200,000 points. Split bigger takeoffs by sheet.
5. Check: `get_quantities`, and compare each group's total with the source. Report any group that differs by more than 2%.
6. If the import stops partway, the error names the sheets already saved. Re-import only the rest.

Tell the user that anyone with these sheets open needs to reload to see the shapes.
