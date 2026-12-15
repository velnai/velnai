---
name: weekly-report
description: Write a weekly report on the business from Velnai. Use when the owner asks how the week went, for a weekly or monthly summary, a report, numbers for the week, or how sales, orders, bookings, leads, campaigns or social posts are doing.
---

# Weekly report

A read-only job: change nothing.

1. Call `business_snapshot` for leads, pipeline, deals won and chats by channel.
2. Call `list_orders` with `days: 7` and `state: "all"`.
3. Call `list_bookings` with `days: 7`. It looks ahead, so it gives the coming week's bookings, not last week's.
4. Call `list_leads` with `days: 7`.
5. Call `list_campaigns` for message campaigns and their results.
6. Call `list_social_posts` with `status: "PUBLISHED"` for what went out and how it did.

Write the report in this order, short:

- **The week in one line.**
- **Numbers:** orders and their total value, new leads, deals won, chats. Compare with the week before only if a tool gave both weeks.
- **Coming up:** next week's bookings.
- **What worked:** the best campaign or post, with its result.
- **What needs a look:** at most 3 things, each with a suggested next step.

Rules:
- Every number comes from a tool result. If something was not available, say "not available" instead of guessing.
- Order values are what was ordered, not money received.
- If the owner wants the report somewhere else, offer the text so they can copy it; this plugin does not send emails.
