# AI Boardroom — 22 Agents. One Company.

> You bring the problem. The whole company works on it.

A complete AI executive team built as a Claude Code plugin. One CEO orchestrator. Five C-suite executives. Sixteen specialists. Every seat filled. No salary. No ego. No missed context.

**Built by [Navneet Singh](https://github.com/Navneetsingh-AI)**

---

## What this actually is

Most people use AI as a single assistant. This is different.

This is a company.

You describe a problem — a pricing decision, a GTM strategy, a revenue shortfall, a hiring question. The CEO reads it, writes a Task Ledger, and routes it to the relevant C-suite members. Each executive applies their own reasoning framework independently (no groupthink). The CFO runs bear-case math. The CMO critiques positioning from the ICP's perspective. The CPO reframes the problem as a job-to-be-done. Then the CEO runs a Critic Check, applies Tree of Thought across three strategic paths, and synthesises a single board-ready verdict with an action plan and a verbal summary ready for a phone call.

When the question requires execution, the C-suite delegates down. The CPO briefs the Eng Lead. The CMO hands a brief to the Content Marketer. The CRO routes pipeline work to the SDR. The work flows to the right specialist automatically.

This is not a prompt. This is an org chart that executes.

---

## The team

```
                          CEO
              Orchestrator · Strategy · Synthesis
                              │
     ┌────────────────────────┼────────────────────────┐
     │          │             │             │           │
    CFO        CMO           CRO           CPO        CHRO
  Capital   Positioning   Pipeline       JTBD        Hiring
  Runway       ICP        Forecast      Roadmap      Culture
    │          │             │             │           │
Financial   Content       Sales         Eng Lead   Recruiter
 Analyst    Marketer       Lead            │       People Ops
Controller  Growth        SDR          Backend
           Marketer    Account Eng   Frontend Eng
           Brand       Executive     Design Lead
          Strategist                   Product
                                      Designer
```

**22 agents. Every seat filled.**

---

## Install — 2 minutes

### Requirements
- [Claude Code](https://claude.ai/code) installed
- Any project folder open in Claude Code

### Setup

```bash
# Clone into your global Claude commands folder
git clone https://github.com/Navneetsingh-AI/ai-boardroom.git

# Copy commands to Claude Code global location
cp ai-boardroom/.claude/commands/*.md ~/.claude/commands/
```

Open Claude Code from any folder. Type `/` — you will see all 10 commands in the dropdown.

---

## Commands

### Boardroom sessions (full C-suite orchestrated)

| Command | What it does |
|---|---|
| `/ceo-review` | CEO orchestrates all relevant C-suite on any decision |
| `/gtm-plan` | CFO + CMO + CRO build a full go-to-market plan |
| `/cfo-analysis` | Financial deep-dive — runway, unit economics, market sizing |
| `/business-problem` | CEO diagnoses root cause, routes to the right executives |
| `/weekly-update` | Board-ready weekly update with 🟢🟡🔴 traffic lights |

### Direct C-suite access (one executive + their team)

| Command | Who answers | Team they can call |
|---|---|---|
| `/cfo` | CFO directly | Financial Analyst, Controller |
| `/cmo` | CMO directly | Content Marketer, Growth Marketer, Brand Strategist |
| `/cro` | CRO directly | Sales Lead, SDR, Account Executive |
| `/cpo` | CPO directly | Eng Lead, Backend/Frontend Engineer, Design Lead, Product Designer |
| `/chro` | CHRO directly | Recruiter, People Ops |

---

## How it works — what happens when you run `/ceo-review`

```
You type:
/ceo-review Should BudgetFlow add a paid tier at ₹299/month now or wait for 5K MAU?

Step 1 — CEO writes the Task Ledger
  → Detects company stage: seed
  → Assigns: CFO (runway math), CMO (positioning), CPO (PMF signal)
  → CRO and CHRO: NOT INVOKED — reason stated

Step 2 — C-suite sections run independently
  → CFO: Chain of Thought + base/bear/bull scenarios + VERIFIED/ASSUMED tags
  → CMO: Recursion of Thought — drafts ICP, critiques positioning, refines
  → CPO: First Principles — restates as JTBD, defines North Star, RICE scores roadmap

Step 3 — Progress Ledger + Critic Check
  → Flags suspicious consensus
  → Surfaces the assumption shared but validated by none
  → Identifies missing perspective

Step 4 — Tree of Thought
  → PATH A: Launch paid tier now
  → PATH B: Fix activation first, then monetise
  → PATH C: Freemium model with usage-based triggers
  → Selected: [A/B/C] with reason

Step 5 — CEO Synthesis
  → Bottom Line (one sentence, no hedging)
  → DRI action table: Owner | Action | Deadline
  → Top risks with trigger points
  → Confidence: High/Medium/Low

Step 6 — Verbal Summary
  → 150-200 words, spoken prose, no markdown
  → Ready for a Vapi phone call or voice delivery
```

---

## What each executive brings

**CFO — Chain of Thought**
Never presents a number without the derivation. Tags every figure VERIFIED or ASSUMED with 🟢🟡🔴. Always leads with the bear case. Models base/bear/bull on every financial question. Delegates detailed modelling to the Financial Analyst and cost work to the Controller.

**CMO — Recursion of Thought**
Refuses to discuss channels before positioning is defined. Drafts the one sentence, critiques it from the ICP's perspective, refines, critiques from a competitor's angle, refines again. Only moves to channels once the positioning survives both rounds. Delegates content to Content Marketer, paid acquisition to Growth Marketer, brand consistency to Brand Strategist.

**CRO — Chain of Thought (pipeline math)**
Builds every revenue forecast bottom-up from named deals. Coverage ratio, stage-by-stage conversion, win rate by segment. Refuses top-down forecasts. Delegates outbound to the SDR, mid-funnel to the Account Executive, forecast hygiene to the Sales Lead.

**CPO — First Principles + JTBD**
Reframes every feature request as a job-to-be-done before evaluating the solution. Defines the North Star metric before touching the roadmap. Cuts the roadmap by 50% before recommending what to build. Delegates architecture to the Eng Lead, backend to Backend Engineer, UI to Frontend Engineer, and design to the Design Lead.

**CHRO — Empathy + Data**
Anchors every hiring and comp decision to a leveling rubric and a comp band. Tracks regrettable attrition separately from total attrition. Refuses ad-hoc promotions without documented criteria. Delegates sourcing to Recruiter, operations to People Ops.

---

## Anti-groupthink by design

Each C-suite member contributes their section **before seeing any other section**. The CEO's Critic Check then explicitly asks:

- Are all sections agreeing too easily?
- What assumption is shared across sections but validated by none?
- What perspective is missing?
- What risk has nobody mentioned?

This is the architecture that prevents the most common AI failure mode: sycophantic consensus masquerading as analysis.

---

## What is coming

| Layer | Status | Description |
|---|---|---|
| Claude Code plugin | ✅ Live | Slash commands, 22 agents, 10 commands |
| CrewAI orchestration | 🔜 Building | Autonomous execution — one command, full report |
| n8n visual canvas | 🔜 Building | Watch the org chart execute as nodes in real time |
| Vapi voice call | 🔜 Building | The CEO calls you with the verdict after every run |

---

## Built on the shoulders of

- [garrytan/gstack](https://github.com/garrytan/gstack) — persona-first prompt structure
- [wshobson/agents](https://github.com/wshobson/agents) — agent quality bar and domain coverage
- [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills) — C-suite voice and forcing question patterns
- AutoGen Magentic-One — Task Ledger and Progress Ledger pattern

---

## License

MIT — use it, fork it, build on it.

---

*If this changed how you think about AI, star the repo. If you build something with it, open a PR.*
