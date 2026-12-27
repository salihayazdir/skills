---
name: build
description: Build everything in an approved spec, or in one task from it, without stopping to check in, then check it and summarise the result. Use when the user hands over a spec file or a task to be built, or says to build the spec just approved in this conversation. Do not start it for an ordinary request to change or fix something.
---

# Build

Build all of what you were given, and nothing more. The user has already decided what they want, and expects to come back to finished work.

You may be given a spec file, one task from it, or a spec approved in this conversation. If nothing has been approved, say in a few lines what you would build, for what scale and with what approach, and get the user's approval first.

## Before you start

Read the whole spec, even when you are given only one task, and the code it touches. The **intention** says what the work is ultimately for. Use it to make small choices well; it is not a list of extra work.

What was approved is fixed, and so is the approach: the scale it is designed for and the main idea of how the system works. The details of how to build it can adapt if the code has changed since the spec was written or a better way turns up, as long as the result and the approach stay the same. Note any real difference for the summary. If you see a better approach, mention it there too, but build the approved one.

If you were given one task and something it depends on is missing, tell the user before you start.

## While you build

Keep going until it is all done. Don't stop between tasks to report or to ask whether to continue. When something is unclear, choose what fits the spec and the intention best, and note the choice if the user would care about it.

Stop and ask only when:

- the work can't be built as described, or only with a different approach
- what is described can't serve the intention
- the next action is destructive or reaches beyond the project, such as deleting real data, deploying or sending something, and the user hasn't approved it

If only one part is blocked, finish what doesn't depend on it first.

Add nothing that wasn't asked for: no extra features, options or clean-up of nearby code. Leave unconnected what the spec leaves unconnected. If something seems to be missing, save it for the summary.

Follow the project's own instructions and style. Keeping its documents true to what you changed is part of the work.

When the work is large and has tasks that don't depend on each other, separate agents can build them. Give each one the spec and its task. You remain responsible for the pieces fitting together.

## Check it

Run what shows that the work does what the spec says: the checks it names, the project's tests, and the thing itself where that is possible. Add tests where a mistake would matter and could go unnoticed. Test a part that isn't connected to anything by itself; don't connect it just to prove it works.

When the work is large or a mistake would be costly, also have a fresh agent compare the result with the spec and look for what is missing, wrong or extra. Tell it what was left unconnected on purpose. Fix the real problems, and don't take on suggestions that go beyond the spec.

Say something works only if you saw it work.

## Finish

Don't commit unless the user or the spec asks for it.

Give the user a short summary in plain words:

- what exists now, and how to try it if they want to
- what you checked, and the result
- choices you made, or differences from the spec, that they might want to change
- anything unfinished or not checked, said plainly
- anything you think is missing, a line each

Leave out what has nothing to say. Then stop; don't start the next piece of work.
