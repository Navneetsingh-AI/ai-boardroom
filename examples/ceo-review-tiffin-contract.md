# Example: `/ceo-review` on a large contract with slow payment

> Fictional business. Run in a Claude Code session with Claude Opus 5.5 on 21 December 2026, following `.claude/commands/ceo-review.md`. Arithmetic checked separately with a script. Not financial advice.

## Input

```
/ceo-review We run a tiffin subscription service in Pune with 420 active subscribers paying ₹3,200 a month. Gross margin is 31%. We have ₹18 lakh in the bank and spend ₹1.2 lakh a month more than we earn. A co-working chain has offered us a contract for 150 lunches every working day at ₹95 per meal, but wants 45 day payment terms. Should we take it?
```

## Output

### Step 1: Task Ledger

```
TASK LEDGER
-----------
Input received: 150 lunches a day at ₹95 on 45 day terms, accept or not
Detected company stage: seed
Core decision: accept, reject or renegotiate the contract
Known facts: 420 subscribers at ₹3,200, 31% gross margin, ₹18 lakh cash,
             ₹1.2 lakh monthly burn
Unknowns: meals per subscriber per month, cost per meal, spare kitchen
          capacity, contract length, tax treatment of the ₹95

C-suite assignments:
- CFO: does a ₹95 meal make money, and how much cash gets stuck?
- CRO: is this a good customer, and what terms can we win?
- CPO: can the kitchen add 150 lunches without hurting subscribers?
- CMO: NOT INVOKED. No positioning question here
- CHRO: NOT INVOKED. Staffing only matters once the price works
```

### Step 2: Independent sections

#### CFO

Before anything else, let's see the math.

- Subscriber revenue: 420 × ₹3,200 = ₹13.44 lakh a month. VERIFIED 🟢
- Gross profit: 31% of that = ₹4.17 lakh. VERIFIED 🟢
- Runway: ₹18 lakh ÷ ₹1.2 lakh = 15 months. VERIFIED 🟢
- Contract revenue: 150 × ₹95 × 22 days = ₹3.14 lakh a month. 22 days is ASSUMED 🟡
- Cost per meal: depends on meals per subscriber, which you didn't give. ASSUMED 🔴

| | Bear | Base | Bull |
|---|---|---|---|
| Meals per subscriber a month (ASSUMED) | 22 | 24 | 26 |
| Cost per meal | ₹100 | ₹92 | ₹85 |
| Margin at ₹95 | minus ₹5 | ₹3 | ₹10 |
| Contract gross profit a month | minus ₹17,700 | ₹9,900 | ₹33,300 |
| Cash stuck, monthly invoice plus 45 days | ₹8.3 lakh | ₹7.6 lakh | ₹7.0 lakh |

If they are invoiced monthly, the oldest meal is paid for about 75 days after you cook it. That is roughly 55 working days of food you fund yourself.

- **Bottom Line:** At ₹95 the contract earns almost nothing and locks up around 42% of your cash.
- **The Bear Case:** You lose ₹5 on every meal and have ₹8.3 lakh outstanding with one customer.
- **Trigger Points:** Walk away if the true cost per meal is above ₹85 and the price stays at ₹95.
- **Confidence:** Medium. Direction is clear, exact margin depends on your meal count.
- **What Would Change My Mind:** A costed recipe showing ₹75 or less per bulk meal.
- **My Recommendation:** Don't sign on these terms.

#### CRO

- One deal would become about 19% of total revenue (₹3.14 lakh out of ₹16.58 lakh). That is heavy but manageable.
- They came to you, which gives you some room to negotiate. A chain also has more branches, and that is the real prize.
- Long payment terms are usually an opening ask. Trade them for something: a fixed daily minimum, a six month term, or a single drop point.

- **Bottom Line:** Good customer, bad first offer.
- **The Leak:** You are discounting on price and on payment time at once. Give one, never both.
- **Sales Motion:** Counter in writing within the week with two options.
- **Forecast Risk:** They cut the headcount after you have added capacity. Ask for a minimum of 120 paid meals a day.
- **Confidence:** Medium. We haven't heard what they pay today.
- **What Would Change My Mind:** They have a cheaper supplier ready to sign.
- **My Recommendation:** Counter at ₹115 on 15 day terms, or ₹110 with 30% paid in advance each month.

#### CPO

- **The JTBD:** The chain is hiring you to make lunch a non issue for its members. Being on time matters more than variety.
- 150 extra lunches all land in the same midday window as your subscribers. The average day doesn't matter, the 11 am to 1 pm peak does.
- **North Star Metric:** share of lunches delivered on time, subscribers and contract counted separately.

- **Bottom Line:** Treat it as a separate line with a fixed menu, or your 420 subscribers will pay for it in late food.
- **Build / Cut / Experiment:** Experiment. One branch, two weeks, fixed menu, before any new equipment.
- **Confidence:** Low. Kitchen capacity was not given.
- **What Would Change My Mind:** Proof that the kitchen already handles 150 more lunches at peak.
- **My Recommendation:** Pilot first.

### Step 3: Progress Ledger and Critic Check

```
PROGRESS LEDGER
---------------
CFO output: complete, with cost per meal assumed
CRO output: complete
CPO output: complete, with capacity unknown
CMO output: not invoked
CHRO output: not invoked

CRITIC CHECK
- Agreeing too easily? Yes. All three say "not on these terms".
  Strongest case against them: bulk cooking of one menu to one address
  should cost less than a home subscriber's meal, so ₹95 may be better
  than it looks.
- Shared assumption nobody checked: that a contract meal costs the same
  as a subscriber meal.
- Missing perspective: the head cook and the delivery lead.
- Risk nobody mentioned: whether ₹95 includes tax. If it does, the
  margin is thinner still. Ask your accountant.

Ready to synthesise: yes, with the cost test as a condition
```

### Step 4: Tree of Thought

| | A: Sign as offered | B: Counter and pilot | C: Decline |
|---|---|---|---|
| Upside | Fast ₹3.14 lakh revenue | Healthy margin and a route to more branches | Full focus on subscribers |
| Downside | Around ₹7.6 lakh stuck for ₹9,900 a month | They may say no | Burn stays at ₹1.2 lakh with no new income |
| Reversibility | Hard once capacity is added | Easy, it is two weeks | Easy, though the offer may not return |
| Second order effects | Every later branch expects ₹95 | Sets a fair price for the whole chain | You still need another way to break even |

**Selected: B.** It tests the biggest unknown, the real cost per meal, for very little money.

### Step 5: Synthesis

**EXECUTIVE REVIEW VERDICT**

**Bottom Line:** Don't sign at ₹95 on 45 days. Counter at ₹115 on 15 days and offer a two week pilot.

**The Decision:** Cost the meal this week, send the counter offer, and run one branch before committing.

**Reasoning:** The customer is attractive but the offer isn't. At an estimated ₹92 per meal, you would earn about ₹9,900 a month and have ₹7.6 lakh waiting to be paid. At ₹115 the same meals earn about ₹75,900 a month, and 15 day terms bring the stuck cash down to about ₹4.6 lakh. That still doesn't cover the full ₹1.2 lakh burn, so this contract helps the business but doesn't rescue it.

**Who Owns What:**

| Owner | Action | Deadline |
|---|---|---|
| CFO | Cost one bulk lunch including packing and delivery | Day 3 |
| CRO | Send the two option counter offer | Day 5 |
| CPO | Time the kitchen at peak with 50 extra meals | Day 7 |

**How to Act:**
1. Count the meals you actually served last month and work out the true cost per meal.
2. Ask the chain what it pays now, whether ₹95 includes tax, and how many branches it has.
3. Send the counter offer with a minimum of 120 paid meals a day.

**What to Watch:** Cost per contract meal in the pilot. Below ₹85 is healthy.

**Top Risks:**
- Late payment. Trigger: any invoice 7 days overdue pauses supply.
- Subscriber quality drops. Trigger: on time lunches fall below 95%.
- They reject the counter. Trigger: no movement on price or terms after two rounds, then walk away.

**Confidence:** Medium. The advice holds across all three cost cases, but the pilot has to confirm the real cost.

**What Would Change My Mind:** A tested bulk cost of ₹75 or less. At that point ₹95 works, and only the payment terms need fixing.

**Your Call:** If you disagree, A is signing for the relationship with a cap of one branch, and C is declining to put the effort into finding more subscribers.

### Step 6: Verbal Summary

The co-working chain wants 150 lunches a day at 95 rupees, and wants to pay you after 45 days. The team's view is that you want this customer, but not this deal.

Here is why. First, the money. We estimate each meal costs you around 92 rupees, so you would earn about ten thousand rupees a month while more than seven lakh sits unpaid. Second, the negotiation. They came to you, so ask for 115 rupees on 15 day terms, with a guaranteed minimum of 120 meals a day. Third, the kitchen. All these lunches land at the same hour as your subscribers' food, so try one branch for two weeks before you promise more.

Your one job this week is to find out what a bulk lunch really costs you. Get that number by day three and send the counter offer by day five.

If they accept, you start a small pilot. If they won't move on price or on payment time, you walk away and put that energy into finding more subscribers.
