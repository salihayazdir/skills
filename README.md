# Skills

My own skills for Claude Code, in one folder per type.

## Development (`dev/`)

For work between a tiny change and a whole application.

| Skill | What it does |
|---|---|
| `/grill` | Interviews me about an idea and ends with a short spec I approve: what is being built, what isn't, for what scale and with what approach |
| `/spec` | Writes the spec to a file and adds the details of how to build it, so another agent can do the work |
| `/build` | Builds everything in a spec, or one task from it, then checks it and summarises the result |
| `/direction` | Records what a project or module is for, what has been decided and what hasn't, in the project's own documents |

Smaller work goes from `/grill` straight to `/build` in the same chat. Bigger work goes through `/spec`. When I already know what I want, I start at `/spec`.

`/direction` can be used at any time. It records only wording I have approved, and it doesn't interview me unless I ask. `/grill` and `/spec` read what it recorded.

The words they use:

- **Intention**: what the work is ultimately for. It guides the design and never adds work.
- **Scale**: how big and how serious the work is meant to be, now and later.
- **Approach**: the main idea of how the system works. I choose it; the details that follow from it are the agent's.
- **Spec**: what is being built and with what approach and, once `/spec` has written the file, the details of how.
- **Task**: one part of a spec, which can be handed over by itself.
- **Direction**: what stays true across all the work: purpose, lasting decisions and what is not decided yet. A decision marked **firm** isn't up for discussion; any other is followed, but better ideas are welcome.

Three rules hold for `/grill`, `/spec` and `/build`: nothing is built before I approve it, what is handed over is built completely, and nothing is added beyond it. The rest is left to judgement, so keep new wording flexible.

## Install

```sh
git clone https://github.com/salihayazdir/skills.git
cd skills
./install.sh        # or ./install.sh dev for one type
```

This links each skill into `~/.claude/skills`, so an edit here takes effect on this computer straight away. To update another computer, run `git pull` there. Run `install.sh` again after a skill is added, renamed or removed, or if this folder moves.

## Add a skill

Create `<type>/<name>/SKILL.md`, add it to this README and run `install.sh`. Names must be unique across types, because all skills are linked into one folder.
