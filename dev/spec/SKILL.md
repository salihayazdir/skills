---
name: spec
description: Write a spec file that an agent can build from without this conversation, with what is being built and the approach at the top and how to build it below. Use when the user asks for a spec, asks to turn an approved grill into a file, or wants work written up to hand to another agent. Do not start it for an ordinary request to build or fix something.
---

# Spec

Write one file that an agent who has never seen this conversation can build from, completely and without asking questions.

It has two readers. The user reads **what**, at the top, and approves it. That part includes the **approach**: the scale the work is designed for and the main idea of how the system works. The agent reads all of it, and **how** is written for the agent: the details that carry the approach out. The user should not need to read that part, so nothing there may be a surprise about the overall design.

Build nothing. Let the size and risk of the work decide how long the file is.

## Start from an approved "what"

If `grill` has just ended with an approved spec, use it as it stands.

If not, write the top part from what the user has told you and get their approval before working out the how. Make sure you know the **intention** (what this is ultimately for), **where this work stops** (a whole feature, or only a part), the **scale** it is meant for and the **approach** the user has in mind, and ask if you don't. Where there is a real choice of approach, offer two or three that differ in their main idea and recommend one. When the work simply follows a design that is already there, say so in a line. If many important choices are still open, suggest `/grill` instead of guessing.

What the user approved is fixed, the approach included. If the code shows that part of it won't work, or won't serve the intention, tell the user and agree the change before you go on.

## Work out the how

Read the code this touches until you know how it works today and what will change. Read the project's direction too, if it records one. If the work conflicts with it or depends on something not decided yet, settle that with the user now, because the builder won't stop to ask.

Write down what the builder can't work out alone, or could reasonably get wrong:

- how the approved approach is carried out in this code, and the reason for a choice when another one looks just as good
- where the work belongs in the code, and what existing code to reuse or follow
- exact names, data shapes and interfaces, where separate pieces must agree on them
- what must not change
- how to check that the work is right

Leave the rest to the builder. Don't write the code in the file, except for a short piece that settles something words can't.

Make the easily changed choices yourself. Bring the user only choices that are hard to undo, change what they get or change the overall design, each with your recommendation. If one of them changes the approach, put it in the part they approve.

The intention guides these choices but adds no work. If something is to be left unconnected, say so plainly, and choose checks that test it by itself.

## Tasks

Split the work into tasks when that helps, for example when different agents may build it or when the order matters. Small work may need none.

A task can be handed over by itself, so it says what it delivers, what it depends on and how to check it. It doesn't have to be a usable feature; a building block or a single layer is fine.

## The file

Save it where the project already keeps such files, otherwise in `plans/`, with a name that says what is being built. Don't commit it unless the user asks. Leave out secrets and customer data.

Begin with a short note to the builder that says:

- Build everything here, or everything in the task you were given, and nothing more.
- Don't stop between tasks to check in. Stop only if the work can't be built as described or can't serve the intention.
- If something seems to be missing, mention it at the end and don't build it.

Then **What**: the approved spec, with its headings. Then **How**: in whatever form suits the work.

Before you finish, read the file as if you knew nothing else. Fix anything that relies on this conversation, can be read two ways or contradicts something else. Everything under What should be covered by How, and nothing under How should go beyond What.

## Hand it over

Give the user the link to the file and the few choices you made that they might want to change. Suggest who should build it: this session, a fresh one or several agents, with the reason in a line. Then wait. Don't start building.
