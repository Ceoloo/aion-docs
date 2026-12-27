# Suppression Process

- **Status:** Draft for review (v0.1). Time targets are proposals
- **Linear:** [AIO-96](https://linear.app/aion-empire/issue/AIO-96)
- **Date:** 2026-12-27
- **Used by:** [pre-send checklist](outreach-pre-send-checklist.md) · [playbook](permitted-source-playbook.md) §5 · [rubric](qualification-scoring-rubric.md) §1

The suppression list is the people and companies we do not email. This is an
operating guide, not legal advice; legal review is open (AIO-91). It covers US
federal rules only.

**The real list never goes in this repository, which is public.** Keep it in one
private, access-controlled place. Where is an open decision.

## 1. What adds an entry

| Trigger | Block | Reason code |
|---|---|---|
| Person opts out, in any words and by any route (email, phone, in person) | That address | `opt_out` |
| Someone asks us not to contact the company | Whole company domain | `company_opt_out` |
| Complaint, spam report or legal threat | Whole company domain; tell the outreach owner the same day | `complaint` |
| Address does not exist (hard bounce) | That address | `bounce` |
| Person says they never gave us, or want removed, their details | That address; delete the rest of their record | `privacy_request` **[Lawyer]** |

If it is unclear whether someone opted out, treat it as an opt-out.

An opt-out covers all marketing email from every AION brand and division, not only this
offer. A company on a shared email provider (such as a free webmail domain) is
blocked by address and company name, never by the provider's domain.

## 2. What we may ask of them

Nothing beyond the reply. The [opt-out rule, 16 CFR 316.5](https://www.law.cornell.edu/cfr/text/16/316.5)
(read 2026-12-27) allows no fee and no details beyond an email address and
opt-out preference. Do not ask why, try to change their mind, or send them to a form
with a login.

## 3. How fast

| Step | Our target (proposed) | Legal limit |
|---|---|---|
| Check the reply mailbox and its spam folder | Every business day | — |
| Stop all queued email to them | As soon as someone sees the request | — |
| Entry on the list | Same business day; end of the next one at the latest | 10 business days |
| Keep the reply route working | As long as outreach runs, and 60 days after the last send | 30 days after each send |

Legal limits are from the [FTC guide](https://www.ftc.gov/business-guidance/resources/can-spam-act-compliance-guide-business),
read 2026-12-27 (stored copy dated 2026-12-26). If nobody can check the mailbox
for a business day, pause sending beforehand.

## 4. Who does what

| Role | Job | Name |
|---|---|---|
| Outreach owner | Checks the mailbox, adds entries, keeps the list | [ ] |
| Backup | Does the same when the owner is away | [ ] |
| Sender | Checks the list before **every** send, including follow-ups and replies | [ ] |
| Reviewer | Weekly: compares the mailbox with the list and fixes gaps | [ ] |

## 5. Check before each send

Do this on the day of the send, not from an old copy.

1. Open the current list. If you cannot open it, do not send.
2. Search for the exact address, then the company domain, then the company name.
3. Search the mailbox, including spam, for anything from that person or company.
4. Any match: do not send. Mark the prospect `excluded`.
5. No match: record your name and the time on the
   [pre-send checklist](outreach-pre-send-checklist.md).

## 6. List format

Only these fields. No job title, phone, notes, message text or opinion.

| Field | Holds |
|---|---|
| `entry` | Email address, domain, or company name if there is no usable domain |
| `entry_type` | `email`, `domain` or `company` |
| `reason_code` | From §1 |
| `requested_on` | Date the request reached us |
| `added_on` | Date it went on the list |
| `added_by` | Initials |

```csv
entry,entry_type,reason_code,requested_on,added_on,added_by
person@example.com,email,opt_out,2026-01-05,2026-01-05,XX
example.org,domain,company_opt_out,2026-01-06,2026-01-06,XX
```

Both rows are invented.

## 7. Keeping and sharing

- Entries do not expire. Deleting one would let us email the person again.
  **[Lawyer]** confirms how long to keep them.
- Remove an `opt_out` only if the person asks, in writing, to hear from us again.
  Keep that message.
- Never sell, share, enrich or use the list for targeting. Under
  [15 U.S.C. 7704(a)(4)](https://www.law.cornell.edu/uscode/text/15/7704) (read
  2026-12-27), an opted-out address may be passed on only to comply with the law.
- Apply it before importing any new prospect list, so blocked people are not
  researched again.

## 8. If we email someone on the list

Stop all sending. The same day, tell the outreach owner and write down what was
sent, when, and which check failed, without extra personal details. Do not email an
apology without advice. **[Lawyer]** Restart only when the cause is fixed.
