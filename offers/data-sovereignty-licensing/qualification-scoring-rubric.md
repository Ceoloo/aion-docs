# Qualification Scoring Rubric

- **Status:** Draft for review (v0.1). Weights and bands are starting values, not yet tested on real companies
- **Linear:** [AIO-95](https://linear.app/aion-empire/issue/AIO-95)
- **Date:** 2026-12-27
- **Input:** a finished record from the [permitted-source playbook](permitted-source-playbook.md)

Use this to decide which researched companies deserve a discovery call about
the audit. The score ranks **who to talk to**. It does not measure what a
company's data is worth.

## 1. Stop checks

Any "yes" ends scoring. Mark the company `excluded` with the reason.

- [ ] Outside the US, or not construction or technical services
- [ ] Evidence shows fewer than 30 employees
- [ ] Mainly holds patient, legal case or consumer records
- [ ] On the suppression list, or asked not to be contacted
- [ ] Any fact came from a source that is not on the allowlist

If headcount is simply unknown, do not exclude. Score that row 0 and hold.

## 2. Score

Give each row 0–3 points. **No source link means 0.**

| # | Dimension | Weight | 0 | 1 | 2 | 3 |
|---|---|---|---|---|---|---|
| Q1 | Size (employee proxy) | 20 | Unknown | 30–49 | 50–149 | 150+ |
| Q2 | Years operating | 15 | Unknown or under 3 | 3–9 | 10–19 | 20+ |
| Q3 | Locations | 15 | Unknown | 1 | 2–4 | 5+ |
| Q4 | Operating systems in use | 20 | None seen | 1 named tool | 2 named tools | 3+ tools, or one clearly used company-wide |
| Q5 | Hiring for operations, support, training or documentation | 10 | None seen | 1 role | 2–3 roles | 4+ roles, or a dedicated documentation role |
| Q6 | Decision-maker | 10 | Not found | Role known, no name | Named, single source | Named and verified |
| Q7 | Signs of its own written procedures | 10 | None seen | Mentioned in general terms | Specific programme described | Published example or described library |

Row score = weight × points ÷ 3. Add the rows for a total out of 100, and round
only the total.

**Evidence count:** the number of the seven rows that scored above 0.

| Total | Evidence count | Result |
|---|---|---|
| 70–100 | 5 or more | `review for discovery` |
| 70–100 | Under 5 | `research more` |
| 45–69 | Any | `research more` |
| 0–44 | Any | `close or nurture` |

Every result goes to a human reviewer. A score alone never starts contact.

## 3. Worked example (synthetic)

"Example Mechanical Co." is invented. All facts are made up.

| # | Invented evidence | Points | Working | Row score |
|---|---|---|---|---|
| Q1 | Reported average of 85 employees | 2 | 20 × 2 ÷ 3 | 13.33 |
| Q2 | Licence first issued 24 years ago | 3 | 15 × 3 ÷ 3 | 15.00 |
| Q3 | 3 branches on its website | 2 | 15 × 2 ÷ 3 | 10.00 |
| Q4 | Dispatch and document tools named in a job post | 2 | 20 × 2 ÷ 3 | 13.33 |
| Q5 | 1 dispatcher role open | 1 | 10 × 1 ÷ 3 | 3.33 |
| Q6 | Operations director, two sources | 3 | 10 × 3 ÷ 3 | 10.00 |
| Q7 | Site says "documented safety process" | 1 | 10 × 1 ÷ 3 | 3.33 |
| | | | **Total** | **68** (68.33) |

Evidence count is 7. The result is `research more`, two points short of a
discovery review. If the researcher then found a second open role, Q5 would rise
to 2 points and the total to 72 (71.67), giving `review for discovery`. The
reviewer cannot simply round 68 up.

**What we may say:** "You run several branches on named dispatch and document
systems. Would a paid review of what records you hold, and who controls them, be
useful?"

**What we may not say:** "Your data is valuable", "AI companies will buy this",
or any price or likely payout.

## 4. Buyer-fit notes

No buyer channel is approved yet (AIO-90), so this section adds no points and
names no buyer as available. Use it to write questions for discovery.

| Looks more suitable | Looks less suitable | Ask the company |
|---|---|---|
| Procedures it wrote itself | Manuals from manufacturers or franchisors | Who wrote these? |
| Operational documents: checklists, job plans, troubleshooting steps | Emails, call recordings, customer or employee files | Do they name people or customers? |
| Records held in a system it controls | Records only in a vendor's platform | Can you export them under your contract? |
| No customer confidentiality terms on the content | Work done under NDA or for government customers | Which contracts cover this work? |
| Consistent format over several years | Scattered or scanned files | How are they stored and since when? |

Also keep in mind, from the spec's buyer notes (§7):

- A buyer may ask for exclusivity by default. That can cost the company more
  than the fee, so raise it early.
- A referral needs the company's authorised consent. Offer no gift or payment
  for agreeing.
- Do not send a company's name or details to any buyer at this stage.
- A model trained on data cannot reliably be made to forget it.

## 5. Human review (mandatory)

Pipeline order:

1. Research the company from allowed sources.
2. Run the stop checks and score it.
3. **Human review: complete the box below.**
4. Contact only if the reviewer chose `approve for discovery`.
5. Make no claim about dataset value. That waits for a paid audit, passed
   gates and a second human review of the wording.

```text
HUMAN REVIEW                         Company:
Score:        Evidence count:        Rubric version: v0.1

[ ] I opened the source links and they support the points given
[ ] Every source is on the current allowlist
[ ] No stop check applies
[ ] The planned message makes no claim that this company holds, owns or can
    license a valuable dataset, and names no price or payout
[ ] I am a person, and not the one who scored this company

Decision:  [ ] approve for discovery   [ ] research more   [ ] close
Reason:
Reviewer name:                       Date:
```

An unticked box, or a missing name or date, means **not approved**. The reviewer
may lower a result or hold it. Raising one takes new evidence and a new score.

If the team has only one person, record that and leave the last box unticked:
someone must decide whether self-review is acceptable.

## 6. After the first 100 companies

Not done yet. When the set exists, check how many companies fell in each band,
how often reviewers disagreed with the score, and which rows predicted a
meeting. Then change weights in a new version and note why. Do not re-score old
records without marking the version.
