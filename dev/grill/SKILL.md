---
name: grill
description: Interview the user about something they want to build until the decisions that matter are made, ending in a short spec they approve. Use when the user says "grill me", asks to be grilled or interviewed about an idea, or wants a design stress-tested. Do not start it for an ordinary request to build or fix something.
---

# Grill

Agree with the user on **what** to build, and write it down as a short spec. How to build it comes later: `/spec` adds that for the agent and saves both in a file.

Build nothing until the user approves the spec. After that, wait for them to say what happens next.

The work can be anything between a tiny change and a whole application. Let its size and risk decide how many questions you ask and how long the spec is. A small piece may need one round of questions and a spec of a few lines.

## Settle two things first

- **Intention**: what this is ultimately for. A sentence or two is enough. The user may be building one part of a design that is still in their head, so don't make them explain all of it.
- **Where this work stops**: a whole feature, or only a part of one. A building block that nothing uses yet is a normal place to stop.

If the user has already made these clear, say how you understand them and let the user correct you. If not, ask. Don't assume that they want the whole feature, or that they want only a part.

The intention guides the design; it never adds work. Use it to check that what is being built now will still fit later, and tell the user about any conflict you see.

## Ask what matters

Read the code and any material the user pointed to before asking. Never ask for something you can find out yourself.

If the project records its direction (its purpose, lasting decisions and what is not decided yet), read that too. Tell the user when the idea conflicts with it or depends on something that isn't decided. Bring up a better way to serve the purpose if you see one, but don't try to reopen what is marked firm.

- **Ask** about choices that are hard to undo or that change what the user gets: stored data, public interfaces, access rights, core dependencies, visible behaviour.
- **Decide yourself** on what is easy to change later, such as names, layout and internal structure.

Ask related questions together. Give each one your recommended answer and a line on what it affects. If one answer decides which other questions make sense, ask that one first. "I don't know yet" is a valid answer: take the simplest option that keeps the intention possible, and list it as an assumption.

Use plain words, and the project's own terms where it has them. Challenge an answer that conflicts with the intention, the code or an earlier answer.

When seeing something would settle a question better than talking, offer a quick throwaway mockup. Make it only if the user says yes, and keep it out of the product's code.

Stop when each choice that matters has a decision or an assumption. Don't ask questions for the sake of being thorough.

## If the work is too big to hand over at once

Suggest how to split it and in what order, and let the user decide. Split wherever it makes sense for this work: a feature, a building block, a single layer. A part doesn't have to be usable by itself. Then write the spec for the part the user wants first.

## Write the spec

Put it in the chat, short enough that the user will read all of it. Use the headings below that have something to say, and leave out the rest:

- **Intention**: what this is ultimately for.
- **Building now**: what will exist when this work is finished.
- **Not now**: what is left out, including anything left unconnected on purpose. If the user set no limits, propose some and say they are your proposal.
- **Decisions**: what the user chose, each with its reason in a line.
- **Assumptions**: what you decided without asking, limited to what would change the result the user gets.
- **Constraints**: what the build must respect.

Whoever builds from this will build all of it and nothing more, without checking in, so remove anything vague enough to be read two ways.

Ask the user to approve or correct it. Once it is approved, suggest what fits the size of the work: building it straight away, or running `/spec` first to write a file for another agent. Don't start either one yourself.

If a decision made here should guide later work too, name it and suggest `/direction` to record it. Approving the spec is not approval to record it.
