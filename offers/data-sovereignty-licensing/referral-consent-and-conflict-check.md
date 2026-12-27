# Referral Path: Incentives, Conflicts and Consent

- **Status:** Draft template for review (v0.1). **No buyer channel is approved** (AIO-90), so no referral can be made today
- **Linear:** [AIO-96](https://linear.app/aion-empire/issue/AIO-96)
- **Date:** 2026-12-27
- **Comes after:** [audit SOP](audit-delivery-sop.md) step 6 · **Needs:** [G1–G8 checklist](licensing-gate-checklist.md)

A referral means telling a data buyer about a company, or giving a company a
buyer's referral link. Even the company's name counts.

**No signed consent record means no referral.** A yes on a call, a friendly
email or a signed audit agreement is not consent.

This is an operating guide, not legal advice. Legal review is open (AIO-91).

## 1. Order of work

1. Check the channel is approved (AIO-90) and re-read its terms that day.
2. Run the incentives check (§2).
3. Run the conflict checks that name nobody to the buyer (§3, steps 1–4).
4. Get signed consent (§4 and §5).
5. Ask the buyer about conflicts (§3, steps 5–6).
6. Confirm all eight gates have passed. A person at AION approves the referral.
7. Refer, sharing only what the form lists. Log it.

If any step fails or is unclear, stop.

## 2. Incentives rule

**Offer nothing of value for agreeing to a referral.** This applies to micro1 and
to any channel that bans inducements. Until a channel's written terms have been
reviewed, treat it as one that does.

[micro1's referral terms](https://www.micro1.ai/legal/referral-terms) (updated
2026-10-14, read 2026-12-27) ban sharing a payout with, or giving any inducement
to, a company, its staff or its owners (§3.3(f)). They do not name gift cards;
the wording is broad enough that we treat them as covered. The spec (§4) also
rules them out.

| Not allowed | Allowed |
|---|---|
| Gift cards, cash, gifts, prize draws, donations in their name | Selling the audit at its normal price |
| Any share of our fee | Telling them about our fee |
| A free or cheaper audit, or faster service, tied to a referral | Declining to refer, with no effect on the audit |
| Paying staff or a third party for an introduction to the company | An unpaid introduction, freely given |
| Rewarding people for forwarding our emails | |

### Incentives check (once per company, before consent)

- [ ] I read every message, proposal and invoice sent to this company
- [ ] None offers or hints at anything in the left column
- [ ] The audit price does not depend on a referral
- [ ] I asked everyone at AION who dealt with this company, and none offered anything
- [ ] I re-read the channel's inducement terms today: [link / version date]

Checked by: [ ]   Date: [ ]

If something was offered, stop. Do not refer the company, and tell the outreach
owner. Withdrawing the offer does not fix it by itself. **[Lawyer]**

## 3. Pipeline-conflict check

Naming a company to a buyer in order to ask "do you already know them?" is itself
sharing. So ask the buyer last, after consent.

| # | Check | How | Stop or hold if |
|---|---|---|---|
| 1 | Suppression | [Search the list](suppression-process.md#5-check-before-each-send) | Any match: stop |
| 2 | Other AION contact | Search our CRM and ask each division | Someone else is in talks: hold until one owner is agreed |
| 3 | Our own interest | Ask whether anyone at AION owns, works for or has a stake in the company | Yes: hold. micro1 requires prior written disclosure (§3.2(e)) |
| 4 | Company's own contacts | Ask the company: are you already talking to this buyer, or to another referrer? Any exclusivity? | Yes: stop, and let them continue directly |
| 5 | Buyer's records (**after consent**) | Use the buyer's approved route. Send the company name only | Already known to the buyer: no referral. micro1 excludes companies already in its system and decides the lead source itself (§3.1) |
| 6 | Written answer | Save the buyer's reply and date | No written answer: hold |

Never race, override or hide another referrer's claim. Never forecast a fee.

```text
CONFLICT CHECK
Company code:            Channel:
Step 1 [ ] clear  [ ] stop        Step 2 [ ] clear  [ ] hold
Step 3 [ ] clear  [ ] hold        Step 4 [ ] clear  [ ] stop
Consent record id (needed before step 5):
Step 5 [ ] clear  [ ] stop        Step 6 [ ] saved: [link]
Decision:  [ ] proceed   [ ] hold   [ ] stop
Checked by / date:
```

A result is good for the day of the referral only. Repeat it if the referral waits.

## 4. Consent flow

1. **Explain first.** Send the blank form. Walk through who the buyer is, what would be
   shared, our fee, and what cannot be undone.
2. **Confirm authority.** Ask who may approve sharing for the company. Check it
   against something other than the signer's own word, such as an officer's
   written confirmation. A job title is not proof. **[Lawyer]**
3. **Give time.** No deadline and no pressure. Suggest they ask their own lawyer.
4. **Sign.** The authorised person completes every line. A blank line means
   the form is not valid.
5. **Check and store.** A second person at AION checks it. Keep it in the private
   workspace, never in this repository.
6. **Use once.** One form covers one buyer and the listed details. A new buyer,
   contact or detail needs a new form.

Consent to a referral does not allow any data to be sent. Every release needs its
own approval under G8.

## 5. Consent form **[Lawyer]**

```text
CONSENT TO ONE REFERRAL                       Record id:

1. COMPANY
Legal name:
Authorised representative (name, role):
Authority confirmed by (evidence):

2. WHO RECEIVES IT
Buyer legal name (one only):
Purpose: to ask whether the buyer wants to discuss licensing with us.

3. WHAT IS SHARED (tick; anything unticked is not shared)
[ ] Company legal name and website
[ ] Business contact: name, role, work email
[ ] General description of record types (exact wording attached)
[ ] Other (state exactly):
Never shared under this form: records, samples, files, customer or employee
details, or the audit report.

4. AION'S FEE
[ ] AION earns nothing from this referral
[ ] AION may earn a fee from the buyer.
    Amount or formula:                Paid when:
We were not offered anything of value for agreeing.        [ ] Confirmed

5. WHAT WE UNDERSTAND
[ ] This is optional. Saying no does not affect our audit, price or service.
[ ] No deal, price or income is promised.
[ ] AION is not our lawyer and does not act for the buyer.
[ ] The buyer has its own terms and may keep what it receives.
[ ] If we later license data, a model trained on it may not be reversible.
[ ] No data moves under this form.

6. EXISTING CONTACT
Already in contact with this buyer or another referrer?  [ ] No  [ ] Yes:

7. HOW LONG, AND CHANGING OUR MIND
Valid until (90 days at most):
We may withdraw at any time, without a reason, by emailing: [MAILBOX]

Signature:                            Date:

AION USE   Checked by (not the person who obtained it):         Date:
```

## 6. Withdrawal

| When | What we do |
|---|---|
| Before the referral | Cancel it the same day and confirm in writing |
| After the referral | Same day: stop. By the next business day: tell the buyer in writing and ask it to delete the details and stop contact |
| Always | Record the date, what was done and any buyer reply. Offer no counter-proposal |

Say plainly that we cannot recall what a buyer has already read or force it to
delete. If the person also wants no more email from us, add them to the
[suppression list](suppression-process.md).

## 7. Referral log

| Company code | Buyer | Consent id | Consent valid until | Gates passed | Conflict check date | Approved by | Referred on | Withdrawn on |
|---|---|---|---|---|---|---|---|---|
| | | | | | | | | |

A row without a consent id must not have a "Referred on" date. Count any that do
as a breach in the [metrics](outreach-metrics.md) and follow "If something goes
wrong" in the [SOP](audit-delivery-sop.md#if-something-goes-wrong).
