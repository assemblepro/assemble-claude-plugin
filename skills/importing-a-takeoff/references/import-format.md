# Takeoff import format

```json
{
  "project_id": "65f0c0ffee0000000000abcd",
  "coords": "pdf_pt",
  "snap": false,
  "groups": [
    {
      "name": "External walls",
      "category": "Walls",
      "height": "2.4",
      "measurements": [
        { "page_id": "65f0...0001", "type": "polyline", "points": [{"x": 102, "y": 88}, {"x": 540, "y": 88}, {"x": 540, "y": 410}], "name": "North and east" },
        { "page_id": "65f0...0002", "type": "line", "points": [{"x": 60, "y": 300}, {"x": 400, "y": 300}], "height": "2.7" }
      ]
    },
    {
      "name": "Sockets",
      "category": "Electrical",
      "measurements": [
        { "page_id": "65f0...0001", "type": "count", "points": [{"x": 120, "y": 140}, {"x": 220, "y": 140}] }
      ]
    },
    {
      "group_id": "65f0...beef",
      "pitch": "30",
      "measurements": [
        { "page_id": "65f0...0003", "type": "polygon", "points": [{"x": 0, "y": 0}, {"x": 300, "y": 0}, {"x": 300, "y": 200}, {"x": 0, "y": 200}] },
        { "page_id": "65f0...0003", "type": "rectangle", "points": [{"x": 120, "y": 60}, {"x": 160, "y": 100}], "deduction": true, "name": "Rooflight" }
      ]
    }
  ]
}
```

| Field | Notes |
|---|---|
| `coords` | `image_px` (default) or `pdf_pt` |
| `snap` | Off by default. Turn on only for points read off an image by eye |
| `type` | `line` and `polyline` are runs (2+ points), `polygon` 3+ corners, `rectangle` 2 opposite corners, `count` 1+ points (one item each) |
| `height` | Turns a run into an area (walls) |
| `depth` | Turns an area into a volume |
| `pitch` | Degrees ("30") or rise over 12 ("6:12"); adjusts roof areas |
| `multiplier` | For example 2 for both faces |
| `deduction` | Subtracts the shape from its group |
| names | Up to 200 characters |

Lengths use the workspace's units: "2.4" or "2400mm" on metric, "8'" or "8' 6\"" on imperial.
