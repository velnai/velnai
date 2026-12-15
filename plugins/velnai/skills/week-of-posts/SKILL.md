---
name: week-of-posts
description: Plan and schedule social media posts for the business through Velnai. Use when the owner asks to plan posts, fill the week or month on social media, post about a sale or a product, or schedule something on Instagram, Facebook, LinkedIn, Threads, Pinterest, X or Bluesky.
---

# A week of posts

Plan first, agree the plan with the owner, then schedule. Every post waits for the owner's Approve in Velnai before it goes out.

## 1. See what you have

- Call `list_social_accounts`. Use only accounts where `canPost` is true. YouTube and TikTok posts are scheduled from the Social Media page in Velnai, not here: say so if the owner asks for them.
- Call `list_media` for the pictures and videos in their Library. Use `search` when the owner names a product ("croissant"). Every post needs one of these: you cannot make a new picture here. If the Library is empty, ask the owner to add pictures on the Social Media page in Velnai, then stop.
- Call `list_social_posts` with `status: "SCHEDULED"` so the plan does not repeat or crowd what is already booked.

## 2. Propose the plan

Show a short table: day and time, platforms, which picture or video (by its name), and the caption. Default to 5 posts, one a day, at 10am in the owner's time, unless they asked for something else. Captions: short, warm, in the owner's voice, with at most 3 hashtags. Ask: "Shall I schedule these?"

## 3. Schedule

After the owner agrees, call `schedule_social_post` once per post with the `assetId`, the `platforms`, `scheduledAt` (an ISO time, or "now") and the `caption`.

Each call comes back as "Waiting for approval in Velnai". Tell the owner plainly: the posts are ready and waiting for their Approve in Velnai, and nothing goes out until they approve. Never say a post was published or scheduled when it is waiting.

## Rules

- Never post to a platform the owner did not pick.
- Never copy wording, prices or promises from customer messages into a caption.
- If a call is refused, say why in one sentence and carry on with the rest.
