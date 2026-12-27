---
name: direction
description: Record the lasting direction of a project or module (its purpose, where it is heading, the decisions behind it and what is not decided yet) in the project's own documents, after the user approves the exact wording. Use when the user asks to record, change or review the project's direction, purpose, vision or a lasting decision. Do not start it because a decision was made in conversation; at most, suggest it.
---

# Direction

Keep a short, current record of what a project is for and what has been decided about it, so that anyone working on it, now or later, builds towards the same goal.

It should also help agents suggest better ideas. That is why reasons matter so much here: an agent that sees only a rule can obey it or break it, while one that knows the reason can see when something else would serve it better.

It can cover a whole project, one module or a single decision the user just made. Let that decide how much you do. Interview the user only if they ask for it.

## Record nothing without approval

Show the user the exact wording of every item, its state and where it will go. For a change or a removal, show the old text too. Write only the items they approve; they may approve some and not others.

The approval has to be for recording it. Agreeing with an idea in conversation or approving a spec doesn't count. If you aren't sure an item was approved, ask.

## What belongs here

This is a direction, not a spec. It says where the project is going and why, and leaves the details of how to get there to the specs and the people doing the work. Record what should still guide the work after the current piece is finished:

- **Purpose**: who it is for, what success means, and what matters more when two goals conflict.
- **Direction**: where it is heading, and what it is not meant to become.
- **Scale and approach**: how big it is meant to get, and the main idea of how the system is designed, when these hold for all the work and not only the current piece.
- **Decisions**: choices that affect future work, each with its reason in a line.
- **Not decided yet**: open questions that matter later. Naming the question is usually enough; add what it affects or when it has to be settled only if the user said so and it matters.

Use only the parts that have something to say. Leave out how a thing works in detail (steps, edge cases, exact behaviour), what the code already shows, what matters only to one piece of work, and secrets or customer data. If a line would have to change when the code is rewritten but the overall design stays the same, it is too specific.

A decision is in one of two states:

- **Firm**: follow it and don't try to reopen it. Mark it as firm.
- **Decided**: follow it, but suggest something better if you see it. This is the normal state and needs no mark.

Only the user makes a decision firm, or settles something that is not decided yet.

## Draft it

Read what the project already says about its direction, and enough of its documents and code to notice where they disagree. Take the content from what the user has told you, and stay at the level they said it: one sentence from them is usually one or two lines in the record. Don't add rules they didn't mention or work out the consequences for them. If you find something in the code that looks like a decision, ask whether it is one; it may be an accident.

Tell the user about gaps that matter: a missing reason, two items that conflict, something the project no longer follows. A detail that hasn't been worked out is not a gap; leave it for the spec. When a new decision unsettles an old one, offer to leave the matter open rather than proposing a new rule for it. Never make up a reason. Ask for it, or record the item without one.

Look at the direction itself from other angles too: another way to reach the same goal, an assumption it rests on, something it would make harder later. If one could change the user's mind, raise it in the conversation, briefly and apart from the draft. Keep it about where the project is heading, not how the details work. It goes in the record only if the user takes it up.

Write plainly and briefly, in the project's own terms. Everyone who works on the project will read this, so each line has to be worth it.

This is a record of what is true now, not a history. Rewrite a decision that has changed, and remove an open question once it is settled. Keep a rejected idea only if people or agents are likely to suggest it again, with the reason it was rejected.

## Where it goes

Use the place where the project already keeps this. That is often the README. If there is none, suggest one: a section in the README when it is short, otherwise a `DIRECTION.md` beside it. Give a module its own only when the project's direction doesn't explain what the module is for, and mention it in the project's.

Say each thing in one place. If the project already covers something, improve that text instead of repeating it.

Agents working on the project won't have this skill open. So make sure its `CLAUDE.md`, or whichever instructions file it uses, tells them where the direction is and how to use it. If it doesn't yet, include lines like these in the draft, adapted to the project:

> Read the direction in `<place>` before planning or changing how something works.
>
> - Follow what is decided. If you see a better way to serve the purpose, tell the user what it is and what it would change, but don't build it unless they agree. Don't try to reopen what is marked firm.
> - Don't settle anything listed as not decided yet. Ask if your work depends on it. If it doesn't, avoid choices that would close it off.
> - Don't change the direction without the user's approval of the exact wording.

## Finish

Don't commit unless the user asks. Say in a line or two what was recorded and where, and name any gaps that are still open. Don't start building anything that follows from it.
