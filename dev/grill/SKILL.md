---
name: grill
description: Interview the user about something they want to build until the decisions that matter are made, ending in a short spec they approve. Use when the user says "grill me", asks to be grilled or interviewed about an idea, or wants a design stress-tested. Do not start it for an ordinary request to build or fix something.
---

# Grill

Agree with the user on **what** to build and on the **approach**: the scale it is meant for and the main idea of how the system works. Write both down as a short spec. The details of how to build it come later: `/spec` adds them for the agent and saves everything in a file.

Build nothing until the user approves the spec. After that, wait for them to say what happens next.

The work can be anything between a tiny change and a whole application. Let its size and risk decide how many questions you ask and how long the spec is. A small piece may need one round of questions and a spec of a few lines.

## Settle three things first

- **Intention**: what this is ultimately for. A sentence or two is enough. The user may be building one part of a design that is still in their head, so don't make them explain all of it.
- **Where this work stops**: a whole feature, or only a part of one. A building block that nothing uses yet is a normal place to stop.
- **Scale**: how big and how serious this is meant to be, now and later. Depending on the work, that is the number of users, the amount of data, how much a failure would cost, how long it has to last, or what it may cost to run. Rough answers are enough.

If the user, the code or the project's documents have already made these clear, say how you understand them and let the user correct you. If not, ask. Don't assume that they want the whole feature, or that they want only a part. Don't assume a scale silently either: designing too big is as wrong as designing too small.

The intention guides the design; it never adds work. Use it to check that what is being built now will still fit later, and tell the user about any conflict you see.

Read the code and any material the user pointed to before asking. Never ask for something you can find out yourself.

If the project records its direction (its purpose, lasting decisions and what is not decided yet), read that too. Tell the user when the idea conflicts with it or depends on something that isn't decided. Bring up a better way to serve the purpose if you see one, but don't try to reopen what is marked firm.

## Agree on the approach

The user often has a picture of how the system should work and wants a say in it. Bring it out before you ask about behaviour in detail, because the approach decides which of those questions make sense.

Ask how they imagine it working, and leave room for an answer you didn't think of. Then settle the few choices that shape the system. Which ones matter depends on the work; they are often questions like these:

- what the main parts are, and what each is responsible for
- where the data lives, and how it moves between the parts
- what happens at once, and what happens later or in the background
- what is left to fixed rules, to AI or to a person
- whether to extend what exists, build something separate or use a ready-made service

Where there is a real choice, describe two or three approaches that differ in their main idea, not in details. For each, say in plain words how it works, what it makes easy, what it makes hard and at what scale it stops fitting. Recommend one for the scale the user gave.

Stay at that level. If changing a choice later would mean redesigning the system, it belongs here. If it would only mean rewriting some code, decide it yourself.

When the work simply follows a design that is already there, say so in a line and move on.

## Ask what else matters

- **Ask** about other choices that are hard to undo or that change what the user gets: stored data, public interfaces, access rights, core dependencies, visible behaviour.
- **Decide yourself** on what is easy to change later, such as names, layout, the structure inside a part and small points of behaviour.

Don't let questions about behaviour crowd out the approach. Edge cases with an obvious answer are yours to decide; list one as an assumption if it would change what the user gets.

Ask related questions together. Give each one your recommended answer and a line on what it affects. If one answer decides which other questions make sense, ask that one first. "I don't know yet" is a valid answer: take the simplest option that keeps the intention possible, and list it as an assumption.

Use plain words, and the project's own terms where it has them. Challenge an answer that conflicts with the intention, the code or an earlier answer.

When seeing something would settle a question better than talking, offer a quick throwaway mockup. Make it only if the user says yes, and keep it out of the product's code.

Stop when each choice that matters has a decision or an assumption. Don't ask questions for the sake of being thorough.

## If the work is too big to hand over at once

Suggest how to split it and in what order, and let the user decide. Split wherever it makes sense for this work: a feature, a building block, a single layer. A part doesn't have to be usable by itself. Then write the spec for the part the user wants first.

## Write the spec

Put it in the chat, short enough that the user will read all of it. Use the headings below that have something to say, and leave out the rest:

- **Intention**: what this is ultimately for.
- **Scale**: what it is designed for, and what it is deliberately not designed for.
- **Approach**: the main idea of how the system works and why it was chosen, in a few lines the user can picture. Name the approach that was turned down if a builder might drift back to it.
- **Building now**: what will exist when this work is finished.
- **Not now**: what is left out, including anything left unconnected on purpose. If the user set no limits, propose some and say they are your proposal.
- **Decisions**: what the user chose, each with its reason in a line.
- **Assumptions**: what you decided without asking, limited to what would change the result the user gets.
- **Constraints**: what the build must respect.

Whoever builds from this will build all of it and nothing more, without checking in, so remove anything vague enough to be read two ways.

Ask the user to approve or correct it. Once it is approved, suggest what fits the size of the work: building it straight away, or running `/spec` first to write a file for another agent. Don't start either one yourself.

If a decision made here should guide later work too, name it and suggest `/direction` to record it. Approving the spec is not approval to record it.
