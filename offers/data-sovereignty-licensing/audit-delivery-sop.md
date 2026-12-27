# Audit Delivery SOP

- **Status:** Draft for review (v0.1)
- **Linear:** [AIO-98](https://linear.app/aion-empire/issue/AIO-98)
- **Date:** 2026-12-27
- **Spec:** [execution spec](../aion-data-sovereignty-licensing-execution-spec.md) §8, minimum delivery SOP
- **General client delivery:** [client onboarding playbook](../client-onboarding-playbook.md)

From signed agreement to final report. Start with metadata. Look at real records
only if the client authorises it in writing, and only inside the client's own
systems.

## Always

- Never ask for, accept or carry away client records. If someone sends them, do
  not open them. Tell the sponsor, delete them with the sponsor's agreement, and
  note it.
- Never put client information into a public AI tool, a shared third-party
  workspace or an AION cloud.
- Do not look at patient, legal case or private customer records at all.
- If you are unsure whether something is allowed, stop and ask.

## Step 1. Sign first

- [ ] Signed [proposal](audit-proposal-template.md) and confidentiality terms **[Lawyer]**
- [ ] Named client sponsor, and the person who can authorise access
- [ ] Client-controlled place to keep notes, registry and report
- [ ] Agreed what happens to our notes at the end

**Done when:** both signatures are on file. No data questions before that.

## Step 2. Metadata questionnaire (first session)

Send the questions ahead. Ask for descriptions, not files.

1. What are the main kinds of records you keep? (procedures, job records, manuals, training)
2. Which system holds each one? Who runs that system?
3. Roughly how much is there, and how far back?
4. Who in the company is responsible for each?
5. Who wrote it: your staff, contractors, a manufacturer, a customer?
6. Which contracts limit how you may use or share it?
7. Does it name people, customers, sites or prices?
8. Who can open it, inside and outside the company?
9. Can you export it all? Have you tried?
10. Do any vendors or AI tools already use it?
11. Is it backed up? When did you last restore from a backup?
12. Is there anything you would never share?

Write "unknown" when they do not know. That is a finding.

- [ ] Each class entered in the [registry](data-asset-registry/README.md) or report inventory
- [ ] Regulated or personal records marked `restricted`

**Done when:** every class has a system, an owner and a sensitivity, or "unknown".

## Step 3. Decide whether a sample is needed

Most audits should not need one. Ask for a sample only if a specific question
cannot be answered from metadata, such as "do these procedures name customers?"

- [ ] The question is written down
- [ ] The class is not `restricted`
- [ ] The client may show it to us under its own contracts

If no, go to step 5.

## Step 4. Authorised sample review (optional)

Get this signed **before** seeing any record:

```text
SAMPLE REVIEW AUTHORISATION
Client:                         Agreement id:
Data class:                     System:
Question to answer:
Most records to be viewed:      Date and time window:
Viewed by (names):
Where:  [ ] on site   [ ] client-controlled remote session
No copies, photos, recordings, downloads or AI tools:  [ ] agreed
Authorised by (client name, role):
Signature / date:
```

During the review:

- The client opens the records and stays present.
- Look at no more than the number agreed. Take notes on the pattern, never on
  the content.
- If personal, customer or regulated details appear, stop. Mark the class
  `restricted`, or `on_hold` while the client decides.

Afterwards:

- [ ] Access removed, and the client confirms it
- [ ] Notes checked: no names, customers, prices or copied text
- [ ] Number actually viewed is recorded

**Done when:** the question is answered, or marked "not answered".

## Step 5. Write the report

- [ ] Fill in the [report template](audit-report-template.md) in the client's workspace
- [ ] Start the [gate checklist](licensing-gate-checklist.md) for any class assessed as "worth a rights review"
- [ ] A second person reviews the commercialization section
- [ ] No price, payout or buyer interest is stated

## Step 6. Present and close

- [ ] Walk the sponsor through risks first, then the recommendation
- [ ] Client signs for the report
- [ ] Our notes returned or deleted as agreed, and confirmed in writing
- [ ] Hours and exceptions recorded for the [profitability scorecard](../client-profitability-scorecard.md)

## Step 7. Referral path (optional, separate)

Not part of the audit. It needs all of these:

- [ ] G1–G8 passed for the class and recipient
- [ ] Signed consent from the client's authorised person, on the
  [referral consent form](referral-consent-and-conflict-check.md#5-consent-form-lawyer)
- [ ] An approved buyer channel, with its terms re-checked that day (none approved: AIO-90)

If anything is missing, the engagement ends at step 6.

## If something goes wrong

Records received by mistake, access wider than agreed, or a copy made: stop and
tell the client sponsor and the AION security owner the same day. Write down
what happened, when and who was involved, without the content. Delete stray
copies only after the sponsor agrees. **[Lawyer]** decides whether anyone else must be told.
