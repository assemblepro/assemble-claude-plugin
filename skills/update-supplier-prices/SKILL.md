---
name: update-supplier-prices
description: Updates material and labour prices in an Assemble library from a supplier price list, invoice or percentage change, shows how the change flows into assemblies, and refreshes rates on open estimates. Use when someone says "here's my new price list", "timber went up 8%", "update my prices" or "refresh the rates on this quote".
license: MIT
---

# Update prices in the Assemble library

1. `get_workspace_info` for currency and units.
2. Find the items with `search_catalog` (name, code or category); check one with `get_library_item`.
3. Pick the tool:
   - Supplier list (pasted table, CSV text, invoice contents): `preview_price_update`. It matches rows to items and lists old and new costs, big swings, unmatched rows and the assemblies that move. Ask before creating new items for unmatched rows with `preview_catalog_items_upsert`.
   - "Put category X up by N%": `preview_bulk_reprice`. This changes the whole workspace: always ask first, even if the user has said to apply without asking.
4. Show the preview as a short before/after table, highlight big swings, and get a yes before `apply_change`.
5. Show the knock-on effect on key assemblies with `explain_assembly_price`.
6. Open estimates keep their old rates until refreshed. If the user wants a job updated, use `preview_line_rates_refresh`. Lines edited by hand stay as they are unless named.

Never guess a price. If a supplier line doesn't clearly match one library item, ask.
