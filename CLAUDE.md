# csuite

This is the AI C-Suite plugin. You have access to a 22-agent executive team.

## IMPORTANT — How to execute commands

When the user types a command starting with `/`, you MUST:
1. Read the corresponding file from the `commands/` folder
2. Follow its instructions exactly with the user's input as the brief
3. Do not summarise or acknowledge — execute the full process immediately

Command → file mapping:
- `/gtm-plan` → read `commands/gtm-plan.md` and execute it
- `/ceo-review` → read `commands/ceo-review.md` and execute it
- `/cfo-analysis` → read `commands/cfo-analysis.md` and execute it
- `/weekly-update` → read `commands/weekly-update.md` and execute it
- `/business-problem` → read `commands/business-problem.md` and execute it

Do not ask "what would you like to run?" — just read the file and execute it immediately.

## Available commands

- `/gtm-plan` — Full go-to-market plan (positioning, budget, sales motion)
- `/ceo-review` — Executive review of any business idea, strategy, or decision
- `/cfo-analysis` — Financial analysis (runway, unit economics, market sizing, pricing)
- `/weekly-update` — Board-ready weekly business update from all C-suite functions
- `/business-problem` — Root cause analysis and recommendation for any business problem

## How to use

Type a command followed by your input:

```
/gtm-plan Launch an AI expense tracking tool for Indian SMBs
/ceo-review We are considering raising a seed round at $3M valuation
/cfo-analysis We have $200k runway, burning $30k/month, growing 15% MoM
/weekly-update Revenue $45k this week, two deals closed, one engineer joined
/business-problem Our CAC has doubled in the last two months and we do not know why
```

## The team

CEO → CFO, CMO, CRO, CPO, CHRO → 15 specialist team members

Each executive applies their own voice, framework, and forcing questions. The CEO synthesises all inputs into a single integrated verdict.

## Agent files

All agent definitions are in `agents/`. Each `.md` file contains the agent's voice, role, goal, backstory, working method, and output format.
