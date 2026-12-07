---
name: tracking-won-jobs
description: Tracks Assemble estimates after they are sent - recording won or lost, logging deposits and stage payments, working through the order list and reporting the sales pipeline. Use when someone says "the Murphy job was accepted", "they paid a 30% deposit", "mark the timber as ordered", "how many quotes did I send this month" or "what's in my pipeline".
license: MIT
---

# Track jobs after the quote

Call `get_workspace_info` first for currency. Payment amounts are in **cents** (1250 = 12.50).

- **Won or lost:** `find_projects`, then `preview_estimate_outcome`.
- **Payments:** `preview_payment_record` for deposits, stage and final payments. Confirm amount, date and method with the user before applying.
- **Ordering:** `get_order_list` gives each material's measured and to-order quantity, rate and value, and warns if the estimate is behind the takeoff. Tick items bought with `preview_items_ordered`.
- **Pipeline:** `pipeline_summary` gives count and value by status (draft, sent, accepted, rejected, paid).
- **Sent PDF:** `get_estimate_pdf_link` returns a short-lived download link for a sent version.

Report back in one or two lines with real numbers and the currency.
