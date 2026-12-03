---
name: importing-a-takeoff
description: Loads a large takeoff that was prepared elsewhere (by another tool, script or agent) into an Assemble project with as few calls and tokens as possible. Use when someone has measurements as JSON, CSV or a list of groups and shapes to upload, says "upload my takeoff", "import these measurements" or is loading hundreds of groups at once.
license: MIT
---

# Import a prepared takeoff

Large imports are expensive today: each group needs its own preview and apply. Plan the calls before starting.

1. `get_workspace_info`, then `get_project_overview` and `list_drawings`. Every target sheet must have a scale; set missing ones with `preview_page_scale` first.
2. Group the input by **sheet, then group, then shape type** (lines, areas, counts go in separate calls). Decide each group's type now: it is fixed by its first shape.
3. For each sheet + group: one `preview_measurements` call with all its shapes (max 200 shapes, 500 points each, names up to 120 characters; split larger groups into chunks of 200). Pass `height`, `depth` and `pitch` on every call.
4. Ask the user once for permission to apply the whole import without per-group confirmation. Then `apply_change` each preview straight away (previews expire after 30 minutes).
5. Don't repeat point lists or snapping details back to the user. Keep a running tally: groups done, shapes added, warnings.
6. Finish with `get_quantities` and compare each group total with the source totals. Report any group that differs by more than 2%.

Tell the user that shapes appear in open sheets only after a reload.
