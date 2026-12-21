# Example: `/cfo-analysis` on doubling marketing spend

> Fictional business. Run in a Claude Code session with Claude Opus 5.5 on 21 December 2026, following `.claude/commands/cfo-analysis.md`. Arithmetic checked separately with a script. Not financial advice.

## Input

```
/cfo-analysis We sell an online course platform for small coaching centres at ₹1,499 a month. We have 260 paying centres, monthly churn is 4%, gross margin is 78%, and we spent ₹3.6 lakh on sales and marketing last month to add 24 new centres. We have ₹42 lakh in the bank and burn ₹3.5 lakh a month. Are our unit economics good enough to double marketing spend?
```

## Output

**Type of analysis:** unit economics first, then runway, because the answer to one decides the other.

Before anything else, let's see the math.

### Numbers used

| Number | Status | Confidence | Source |
|---|---|---|---|
| Price ₹1,499 a month | VERIFIED | 🟢 | Your input |
| 260 paying centres | VERIFIED | 🟢 | Your input |
| Churn 4% a month | VERIFIED | 🟡 | Your input, but a single figure with no trend |
| Gross margin 78% | VERIFIED | 🟢 | Your input |
| ₹3.6 lakh spent, 24 centres added | VERIFIED | 🟡 | Your input, but only one month |
| Cost to acquire a centre stays flat when spend doubles | ASSUMED | 🔴 | Rarely true. The bear case tests it |

### Derivation

- **Monthly revenue:** 260 × ₹1,499 = ₹3,89,740
- **Gross profit per centre:** ₹1,499 × 78% = ₹1,169 a month
- **Cost to acquire (CAC):** ₹3,60,000 ÷ 24 = ₹15,000
- **Payback:** ₹15,000 ÷ ₹1,169 = 12.8 months
- **Lifetime value (LTV):** ₹1,169 ÷ 4% = ₹29,230
- **LTV to CAC:** 1.95
- **Net growth:** 24 added, about 10 lost, so roughly 14 a month
- **Simple runway:** ₹42 lakh ÷ ₹3.5 lakh = 12 months

At 24 new centres a month and 4% churn, the base stops growing at 24 ÷ 4% = 600 centres. Marketing alone can't take you past that.

### CFO ANALYSIS

**Bottom Line:** No. Each centre returns about twice what it costs to win, which is too thin to double spend on, and doing so could empty the bank in about 8 months.

**Key Numbers:**

| Metric | Bear | Base | Bull | Source |
|---|---|---|---|---|
| Monthly churn | 6% | 4% | 2.5% | Base VERIFIED, others ASSUMED |
| CAC | ₹21,000 | ₹15,000 | ₹15,000 | Base VERIFIED, bear ASSUMED at 40% higher |
| LTV | ₹19,487 | ₹29,230 | ₹46,769 | Derived |
| LTV to CAC | 0.9 | 1.95 | 3.1 | Derived |
| Payback | 18.0 months | 12.8 months | 12.8 months | Derived |
| Cash runs out, spend held | Month 13 | Month 19 | Doesn't run out within 5 years | Modelled |
| Cash runs out, spend doubled | Month 7 | Month 8 | Month 9 | Modelled |

The cash model adds new centres and removes churned ones each month. It assumes other costs stay flat and customers pay monthly.

**The Bear Case:** Doubling spend pushes you into weaker leads. CAC rises to ₹21,000, churn rises to 6%, and every new centre loses money over its lifetime. Cash is gone in month 7.

**Trigger Points:**
- Churn at or below 2.5% for three months in a row: test a 25% increase in spend
- CAC above ₹18,000 in any month: freeze spend at the current level
- Bank balance below ₹21 lakh: cut burn that month, don't wait for a raise

**Financial Risks:**
- Even at today's spend, the base case runs out of cash around month 19. Trigger: burn still above ₹3 lakh six months from now.
- One month of acquisition data may be a fluke. Trigger: the last six months average fewer than 20 new centres for the same spend.

**Confidence:** Medium. The arithmetic is solid, but churn and CAC each rest on one data point.

**What Would Change My Mind:** Proof that centres older than six months churn at 2% or less. That would mean the problem is onboarding, and it can be fixed quickly.

**My Recommendation:** Hold marketing at ₹3.6 lakh and fix churn first. Cutting churn from 4% to 2.5% lifts LTV by 60% with no extra ad spend. Offer annual plans to bring cash forward, and look at spend again in 90 days.
