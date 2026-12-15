---
name: build-automation
description: Build or change an automation in Velnai. Use when the owner wants something to happen automatically, such as thanking new customers, reminding people about bookings, asking for reviews, following up on abandoned carts, or posting on a schedule, or asks to turn an automation on or off.
---

# Build an automation

Talk it through first, then build. Nothing goes live without the owner's Approve in Velnai.

1. Call `list_automations`. If one already does this job, offer to change it instead of making a second one.
2. Make sure you know, in the owner's words:
   - **When** it starts: a new order, a new contact, a booking, a time every week, a keyword in a chat.
   - **What** it does: the message, the wait between steps, the channel (WhatsApp, SMS, email).
   - **Who** it reaches.
   Ask only for what is missing, one short question at a time.
3. Call `build_automation` with `request` holding every detail the owner gave, in their own words. Pass `automationId` to change an existing one. To start from a ready-made design, pass `templateId`: `review-request`, `ai-calling`, `whatsapp-order`, `shop-welcome`, `shop-win-back`, `social-daily` or `blog-post`.
4. It comes back waiting for approval. Tell the owner the plan is ready for their Approve in Velnai, in one or two sentences describing what it will do.
5. If they want it switched on or off, call `switch_automation`. That also waits for their Approve in Velnai.

Rules:
- Never say an automation is live or running unless a tool said so.
- An automation does one job. Two jobs means two automations.
