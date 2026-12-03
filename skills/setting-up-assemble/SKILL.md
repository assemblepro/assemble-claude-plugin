---
name: setting-up-assemble
description: Sets up an Assemble workspace for estimating - checking units and currency, loading a library of materials and labour rates, building assemblies (priced build-ups such as stud walls or slabs) and creating estimate templates and customers. Use when someone is new to Assemble, says "set up my library", "build a stud wall assembly", "create a template for extensions", "load my customers" or asks what they have set up.
license: MIT
---

# Set up an Assemble workspace

A good setup makes every later estimate fast: get the library, assemblies and one template right once, then reuse them.

## How Assemble fits together

- **Library item**: one priced thing (material, labour, plant, subcontract) with a unit, cost, markup or margin, tax, cost type (MAT, LAB, EQP, SUB...), category and optional pack size for ordering.
- **Assembly**: a recipe of library items priced per one unit (m, m2, m3 or ft, SF, CY, or each). See [references/assembly-rules.md](references/assembly-rules.md).
- **Template**: sections of rows; each row links a library item, an assembly or a custom rate, and has a colour used on drawings. A project started from a template gets one measurement group per row.

A library price change flows into every assembly and template that uses it.

## Steps

1. **Workspace.** `get_workspace_info`; confirm company name, currency, tax and metric or imperial with the user. Wrong values are fixed in the app's company settings. Remind them to add their logo, address and default terms there too: those go on every estimate PDF and the AI can't set them.
2. **Library.** `search_catalog` to see what exists. Load a supplier list or rates sheet with `preview_catalog_items_upsert` (name, unit, cost, cost type, category, pack size). Items match by id, then code, then name, so existing items update rather than duplicate.
3. **Assemblies.** For common build-ups use `preview_assembly_build`. Check each with `explain_assembly_price` at a realistic quantity (25 m2 or 250 SF) and show the breakdown.
4. **Template.** `preview_template_create` with sections in the order the user quotes (for example Preliminaries, Groundworks, Framing, Roofing, First fix, Second fix, Finishes). Give each row a distinct colour. Use `duplicate_of` to start from an existing template. Make template edits **one at a time**, not in parallel: parallel edits to one template can conflict.
5. **Customers (optional).** `preview_customers_upsert`.

Finish by telling the user what you created, what you assumed (spacings, wastage, coverage) and what to check.

Use the user's trade terms (plasterboard or drywall, skip or dumpster) and the account's units: "2400mm" or "8' 6\"", "400mm" or "16in" centres.
