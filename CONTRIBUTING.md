# Contributing to AI Boardroom

Thanks for wanting to help. You don't need to be a programmer. Everything here is plain markdown, so if you know how a good finance head, recruiter or sales lead thinks, you can improve this project.

## Good ways to help

- **Report a weak answer.** Open an issue with the command, the exact input you typed, and what was wrong with the reply. This is the most useful thing you can send.
- **Sharpen a role.** Fix advice that is generic, outdated or wrong for your industry or country.
- **Add an example.** Run a command on a made up business and share the output.
- **Add a specialist or a command.** Open an issue first so we can agree it is needed.

## How the repo is laid out

| Folder | What it holds |
|---|---|
| `.claude/commands/` | All 10 slash commands. `install.sh` copies these to `~/.claude/commands/` |
| `commands/` | A second copy of the 5 boardroom commands, listed in the plugin manifest |
| `agents/` | One profile per role: voice, goal, working method, expected output |
| `.claude-plugin/plugin.json` | The plugin manifest |
| `examples/` | Real outputs from the commands |

Two things to know before you edit:

1. **The commands do not read the files in `agents/`.** Each command contains its own instructions for the roles it uses. If you improve a role profile and want the slash commands to change too, edit the matching command as well.
2. **Five commands exist in two places.** `business-problem`, `ceo-review`, `cfo-analysis`, `gtm-plan` and `weekly-update` must be identical in both folders.

## Try your change

You need [Claude Code](https://claude.ai/code). Fork the repo, then:

```bash
git clone https://github.com/YOUR-USERNAME/ai-boardroom.git
cd ai-boardroom
git switch -c my-change
```

Edit the command in `.claude/commands/`, then start `claude` inside the repo folder and run it. If you installed AI Boardroom earlier, run `bash install.sh` again first. It overwrites the 10 command files of the same name in `~/.claude/commands/`, so back up any you have customised.

Test with at least two different business problems, including one where key numbers are missing. A good answer asks for or labels what it doesn't know. It never invents a figure and presents it as fact.

If you changed one of the five shared commands, copy it across and check that nothing differs:

```bash
cp .claude/commands/ceo-review.md commands/ceo-review.md
for f in commands/*.md; do cmp "$f" ".claude/$f"; done
```

No output from the last line means the copies match.

## Adding a specialist

1. Copy a similar profile from `agents/teams/`, for example `agents/teams/sales/sdr.md`.
2. Update the block at the top: `name`, `description`, `layer: team`, `parent` (the executive it reports to), `model` and `tools`.
3. Keep the same sections: Voice, Role, Goal, Backstory, How you work, Inputs you expect, Outputs you produce.
4. Add its path, without `.md`, to `agents` in `.claude-plugin/plugin.json`.
5. Add it to the parent executive's command, such as `.claude/commands/cro.md`: once under team assignments with a clear "Invoke when", and once under team contributions. Without this step the command will never call it.
6. Add it to the team chart in `README.md`.

## Adding a command

1. Create `.claude/commands/your-command.md` with `name` and `description` at the top.
2. Follow the shape of the existing ones: frame the question, do the analysis, finish with a fixed output block, then list failure modes.
3. Add it to the command tables in `README.md` and the list printed by `install.sh`.
4. Include one example output in your pull request.

## Adding an example

- Use a fictional business. Never include real company, customer or employee data.
- Show the exact input, the model used and the date.
- Paste the output as it came. If something in it is wrong, say so in a note above it instead of quietly fixing it.

## What makes a good role

- It has a point of view. "Lead with the bear case" helps. "Provide financial insights" does not.
- It says what it will refuse to do.
- It names the numbers it looks at and the thresholds that worry it.
- It works for a small business as well as a funded startup.

## Sending your pull request

Keep each pull request to one change. In the description, tell us what was wrong, what you changed, and paste a short before and after from a real run.

By contributing, you agree that your work is released under the [MIT license](LICENSE).
