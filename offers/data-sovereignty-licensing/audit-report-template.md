# Audit Report Template — Sovereign Data Opportunity Audit

- **Status:** Draft template for review (v0.1)
- **Linear:** [AIO-98](https://linear.app/aion-empire/issue/AIO-98)
- **Date:** 2026-12-27
- **Use with:** [delivery SOP](audit-delivery-sop.md) and [gate checklist](licensing-gate-checklist.md)

Copy everything below the line into the client's own workspace. Replace the
brackets. Write for the owner, not for a data team. Keep it useful even if the
answer is "do not license anything".

---

# Sovereign Data Opportunity Audit: [Client]

| Field | Value |
|---|---|
| Agreement id | [ ] |
| Audit dates | [ ] to [ ] |
| Client sponsor | [ ] |
| Prepared by / reviewed by | [ ] / [ ] |
| Method | [ ] Metadata only   [ ] Metadata plus authorised sample review |
| Where this report is stored | [client-controlled location] |

## 1. Summary

- **What you hold:** [one sentence]
- **Biggest risk today:** [one sentence]
- **Recommended next step:** [no license / readiness work / infrastructure / stop]
- **Decision needed from you:** [what, by when]

## 2. What we looked at

- Systems covered: [ ]
- Systems not covered, and why: [ ]
- People interviewed (role only): [ ]
- What we were told but did not verify: [ ]

## 3. Data inventory

One row per class of data. Estimates only: no records, names or samples.

| # | Class | System | Volume (estimate) | Owner | Sensitivity | Status | How we know |
|---|---|---|---|---|---|---|---|
| 1 | [e.g. internal procedures] | [ ] | [about N files] | [role] | [public / internal / confidential / restricted] | [active / on hold / retired] | [interview / screen seen / sample] |

These columns match the [Data Asset Registry](data-asset-registry/README.md).

## 4. Sovereignty risk

For each class: could you lose control of it, or are you already sharing it?

| # | Question | Finding | Evidence | Risk (low / medium / high) |
|---|---|---|---|---|
| 1 | Who can open it, inside and outside the company? | | | |
| 1 | Where is it stored, and who runs that system? | | | |
| 1 | Can you export all of it, and leave the vendor? | | | |
| 1 | Does any vendor or AI tool reuse it? | | | |
| 1 | Is it backed up, and has a restore been tested? | | | |

**Low:** you control access, storage and exit. **Medium:** one of these depends
on someone else or is unknown. **High:** outsiders have access you did not
intend, or you could not get the data back.

Fix first: [up to three actions, each with an owner and a date]

## 5. Commercialization assessment

Do this only for classes that are not `restricted`. "None" is a normal answer.

| # | Who created it | Third-party terms | Personal data? | Possible use by a buyer | Gates still open | Assessment |
|---|---|---|---|---|---|---|
| 1 | | | | | [G1, G2 …] | [not suitable / needs work / worth a rights review] |

- "Worth a rights review" is not a valuation and not a promise that a buyer exists.
- We give no price or income estimate.
- A license gives up some control. A model trained on your data cannot reliably
  be made to forget it.

Human review of this section, before the client sees it:

- [ ] Every statement about value or suitability is supported by evidence above
- [ ] No price, payout or buyer interest is stated or implied

Reviewer (not the author): [name]   Date: [ ]

## 6. Recommended next step

Choose one.

- [ ] **No license.** Keep the data private. Reason: [ ]
- [ ] **Readiness work.** Close these gaps first: [ ]
- [ ] **Infrastructure.** Improve storage, access or exit first: [ ]
- [ ] **Stop.** Reason: [ ]

| Action | Owner | Due | Done when |
|---|---|---|---|
| | | | |

## 7. Gate status

Attach the completed [G1–G8 checklist](licensing-gate-checklist.md).

Passed: [ ]   Not passed: [ ]   Not started: [ ]

No referral or transfer may happen unless all eight have passed.

## 8. Limits of this audit

- It is based on what you told us and showed us on the dates above.
- It is not legal advice, a privacy or security certification, or a valuation.
- **[Lawyer]** Questions for your counsel: [ ]

Received by (client): [name]   Date: [ ]
