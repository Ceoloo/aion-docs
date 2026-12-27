# Continuous Assurance: Managed Service

- **Status:** Draft for review (AIO-58). **Not ready to sell.**
- **Date:** 2026-12-27
- **Builds on:** the finished [assurance design](../architecture/continuous-assurance-v1.md)
  (AIO-47), which owns the check catalog, cadence, severity levels and evidence
  format. This page adds how the service is run for a client.
- **Offer summary:** [Security Operations Lite](techops-security-operations-lite.md)
  and [offer page](techops-security-offer-ladder.md#4-continuous-assurance)
- **Report:** [template](continuous-assurance-monthly-report-template.md) and
  [synthetic example](examples/continuous-assurance-monthly-report-synthetic.md)

**How to read this page.** "Assumption" marks a working value nobody has agreed
to. "Decision" marks something only Loo can settle. Neither may be quoted to a
client as a commitment.

## 1. What AION does, and does not

| AION does | AION does not |
|---|---|
| Reads agreed signals with view-only access | Hold standing admin access to client systems |
| Follows up on findings during cover hours | Watch around the clock or run a staffed security center |
| Explains each finding and recommends a next step | Make a change without the client's approval |
| Re-runs the check after a fix | Mark something fixed without a passing re-check |
| Reports what it could not see | Count a missing signal as a pass |
| Helps the client contact a specialist | Do forensics, legal notices, ransom negotiation or breaking-in tests |

**No automatic changes at launch.** The design allows some low-risk fixes to run
by themselves. This service starts with none. Turning any on is a decision, one
fix at a time.

### Who responds

| Role | Who | Does |
|---|---|---|
| Assurance operator | One named AION person | Reviews findings, contacts the client, writes the report |
| Client security contact | Named by the client | Receives alerts, owns the response, approves changes |
| Client backup contact | Named by the client | Same, when the first is away |
| Fixer | Client's IT person or provider, or AION under a signed scope | Makes the approved change |
| Specialist | Chosen and hired by the client | Incident response, forensics, legal, testing |

The client owns the incident. AION supports it within the agreed scope.

## 2. Signals needed for each item

Nothing here is connected for a client today. "Oldest allowed" is an
**assumption**: past that age, the result becomes `unknown`.

| Item | Checks | Signal needed | Minimum fields | Oldest allowed | Built today |
|---|---|---|---|---|---|
| External exposure | `CA-EXP-01`, `CA-EXP-02` | Outside view of agreed domains and addresses, certificate dates | Asset, owner, open service, certificate expiry | 2 days | No |
| Identity and permission drift | `CA-ID-01` to `03`, `CA-AP-01`, `CA-AP-02` | Sign-in system export, app approvals, remote-access test record | Account reference, admin role, sign-in method, app scope | 2 days; path test 100 days | No. One file-based check is on an unmerged branch. |
| Agent-policy violations | `CA-AG-01` to `06`, `CA-RV-01`, `CA-RV-02` | Agent list, refused and completed actions, off-switch drills | Agent, owner, limits, decision, reason, time | 1 day; drills 90 days | Prototype for `CA-AG-01` to `04` and `CA-RV-02` |
| Credential and secret posture | `CA-CT-01` to `03` | Key and token list compared with live grants, secret-scan results | Owner, system, scope, expiry, location. **Never the secret itself.** | 2 days | No |
| Backup and restore health | `CA-BK-01` to `04` | Backup job results, off-site copy status, restore record | System, last good backup, target, restore date and result | 2 days; restore 90 days | No |
| Cloud and SaaS drift | `CA-CL-01` to `03` | Settings export compared with the agreed baseline | Setting, expected, found, who changed it | 8 days | No |
| Endpoint and security alerts | `CA-RT-01`, `CA-RT-02` | Device protection console, alert feed | Device reference, protected or not, last seen, alert state | 2 days | Partial `CA-RT-01`, for the AION platform only |
| Known vulnerabilities | `CA-VN-01`, `02`, `CA-NW-01`, `CA-WEB-01` | Scanner or vendor patch status for agreed assets | Asset, issue ID, severity, exposed or not, patch date | 2 days; weekly checks 8 days | No |
| Exceptions and overdue fixes | Findings register, no catalog ID | The register in section 5 | Owner, due date, expiry, approval | 1 day | No |

The supply-chain, certificate-issuer and ransomware-set checks (`CA-SC-*`,
`CA-TR-*`, `CA-RR-01`) are agreed per client. `CA-RT-01` accepts health values
from its caller, so it cannot support a client report yet
([detail](techops-security-offer-readiness.md#notes-on-continuous-assurance)).

Rules for every signal:

- View-only, least access, revocable by the client at any time.
- Every result records its source and the time it was observed.
- A missing, stale or failed feed is `unknown` or `error`. It is never a pass.
- Two missed runs in a row open a finding about the feed.

## 3. Severity and response

Severity levels come from the [design](../architecture/continuous-assurance-v1.md#severity).
The response targets there are kept as they are, and counted **only in cover hours**.

| Severity | Plain meaning | Who is told, and how | First reply (assumption) | AION may do without asking |
|---|---|---|---|---|
| Critical | Someone may be able to get in now | Both client contacts, by phone and message | 1 cover hour | Investigate and advise |
| High | A main protection has slipped | Client contact, by ticket and message | 4 cover hours | Investigate and advise |
| Medium | Small slip, limited effect | Next working-day summary | Next working day | Log and advise |
| Low / info | Tidy-up | Monthly report | In the report | Log |

"First reply" means a person has looked and contacted the client. It does not
mean fixed. Low-confidence findings are always reviewed by a person before the
client is asked to act.

## 4. Cover and SLA assumptions

One person cannot promise an answer at any hour. What is realistic is a reply on
working days, during set hours, with known gaps for holidays and illness.

| # | Assumption, not a commitment | Needs |
|---|---|---|
| A1 | Cover is working days only. Hours: ____ | **Decision.** The [support tiers](support-tiers.md) default is New York weekdays, with no hours stated. |
| A2 | Alerts outside cover go straight to the client's contacts and wait for AION until cover resumes | Alert routing, built and tested |
| A3 | Planned absence is announced ahead. Notice: ____ days | **Decision** |
| A4 | There is no second AION operator, so unplanned absence can delay every target | Told to the client before signing, or a backup operator hired |
| A5 | Response times are aims. No credits are owed if missed | **Decision** and contract review |
| A6 | Client contacts answer critical issues themselves, at any hour | Client agreement |
| A7 | Monthly report arrives by working day ____ of the next month | **Decision** |
| A8 | Maximum number of clients one operator can cover: ____ | **Decision**, after a timed month on AION itself |

After-hours cover must not be sold while A4 holds.

### Time to fix

These are **assumptions** for agreeing due dates. The clock belongs to whoever
owns the fix.

| Severity | Suggested due date |
|---|---|
| Critical | Contain the same day, fix within 7 days |
| High | 21 days |
| Medium | 60 days |
| Low | Next quarterly review |

## 5. Exceptions

An exception is a written choice to live with a finding for a set time.

- It names the finding, reason, risk in plain words, any temporary protection,
  client owner, approver, start date and expiry date.
- Longest life (**assumption**): critical 14 days, high 60 days, medium 180 days.
- The client's owner approves it. AION can advise but cannot accept risk for them.
- It stays in every report until closed. The check still shows `fail`.
- At expiry the finding reopens at its original severity and is overdue. There is
  no automatic renewal.
- A warning goes out 14 days before expiry, or at the start for shorter ones.

## 6. Incident escalation

An incident is a finding with signs that something has actually happened.

| Step | AION | Client |
|---|---|---|
| 1. Notice | Opens a record with times and evidence | Reports anything staff noticed |
| 2. Tell | Calls both contacts, in cover hours | Confirms who is in charge |
| 3. Contain | Recommends the smallest safe step | Approves it. Their fixer does it. |
| 4. Hand over | Shares evidence, stays available in cover hours | Calls their specialist, insurer and lawyer |
| 5. Recover | Re-runs checks after the fix | Approves any restore |
| 6. Learn | Adds a timeline to the monthly report | Agrees follow-up actions |

Hand over to a specialist straight away for suspected ransomware, money moved,
client or customer data taken, an attacker still active, or anything that may
need a legal notice. If no AION person is in cover, the client starts at step 3
with their own specialist. Their emergency numbers must be agreed before the
service begins.

## 7. Keeping, hiding and returning data

Retention values are **assumptions** until contract and legal review.

| Data | Kept for | Why |
|---|---|---|
| Raw exports from client systems | 90 days | Enough to re-check a finding |
| Evidence records (result, time, source, fingerprint) | 13 months | Compare the same month a year later |
| Findings, exceptions, incident records | Contract term plus 12 months | Handover and questions |
| Monthly reports | Contract term plus 12 months | Client also keeps their own copy |
| Passwords, keys, tokens, message contents | Never collected | Not needed for any check |

- The client's own audit logs are separate. `CA-CL-03` expects at least 180 days.
- **Hide before storing.** Replace names and emails with references such as
  `user-07`. Remove secrets, customer data, message text and private addresses.
  If a feed cannot be cleaned, do not store it.
- Reports show references. The client holds the key that maps them to people.
- Each client's evidence is separate. Access is logged. No client's data is used
  in another report, in marketing, or to train a model.
- The client can view or export their evidence at any time, and can ask for early
  deletion. The report then says which evidence was deleted.
- At the end: access removed, evidence exported, the rest deleted on schedule,
  deletion confirmed in writing.

## 8. Restore rehearsals

A backup that has never been restored is counted as unproven.

| Rehearsal | How often | Check |
|---|---|---|
| Restore a sample from each agreed system | At least every 90 days | `CA-BK-02` |
| Ransomware practice: rebuild from the protected copy | At least every 90 days | `CA-BK-04` |
| After a major system or backup change | Within 30 days (**assumption**) | `CA-BK-02` |

The 90-day limits come from the existing catalog. One session can cover both.
The client approves each rehearsal. It goes into a separate place, never over
live data. Record the system, backup date, time taken, target time, what was
checked, result, who did it and what failed. A failed rehearsal is a high finding.

## 9. Monthly report schema

The [template](continuous-assurance-monthly-report-template.md) is the layout.
This is what must be in it.

| Section | Required fields | Rule |
|---|---|---|
| Cover | client, period, prepared by, prepared on, standard version, cover hours | One client per report |
| Summary | result counts, open findings by severity, closed this month, decisions needed | No overall "secure" verdict |
| Coverage | for each check: ID, framework control, source, last observed, status, severity | Every check in scope appears once |
| Unknowns | check, why, since when, what is needed, owner | Required, even if it says "none" |
| Findings | ID, check, severity, opened, age, due, owner, next step, evidence ID | Overdue items first |
| Changes since last month | item, before, after | Say so if there is no earlier report |
| Incidents | ID, times, what is known, what is not known, status | "None detected" is not "none happened" |
| Exceptions | finding, approver, reason, expiry | Expired ones go under findings |
| Fixes checked | finding, approved by, fixed on, re-check evidence ID | No re-check, no closure |
| Restore rehearsals | system, date, result, next due | Show age in days |
| Decisions made | what was approved or declined, by whom | |
| Service limits | what was out of scope, missed response aims | Always included |
| Next 30 days | action, owner, date | |
| Evidence index | evidence ID, check, observed at, location | Location opens only for the client |

Rules that keep the numbers honest:

- `pass + fail + unknown + error` equals the number of checks in scope.
- Status words and evidence fields match the
  [evidence format](../architecture/continuous-assurance-v1.md#4-evidence-storage-format).
- An `unknown` scores 0 and never appears in a "percent passed" figure on its own.
- Every number can be rebuilt from the evidence index. Record the check version
  and a fingerprint of each raw export, so a second person gets the same result.
- "Framework control" uses the standard's `SIS-*` IDs. The SIAF v0.1 control IDs
  can be added once that framework is on main. It is a way to sort evidence, not
  a certificate.
- The report says what was observed. It makes no compliance or certification claim.

## 10. Testing that tries to break in

Not part of this service. All checks here only read. AIO-69 owns the full rules,
and is still open. Until it is settled:

- No active test without a signed scope, asset list, dates, rules and a stop contact.
- Refer the client to a specialist when they need a penetration test or red team,
  when a contract or insurer asks for one, or when a finding can only be confirmed
  by attacking a live system.
- The client hires the specialist, gives consent, and decides what to share.
- Results come back as findings, with evidence, severity, owner, fix and re-test.

## 11. Before the first client

- [ ] Evidence stored permanently and kept separate per client
- [ ] View-only connections proven on a test account for each item sold
- [ ] `CA-RT-01` no longer accepts results from its caller
- [ ] Alerts reach a person, tested in and out of cover hours
- [ ] One full month run on AION itself, with hours recorded
- [ ] A restore rehearsal recorded and less than 90 days old
- [ ] A real report reviewed by someone who did not write it
- [ ] Contract, retention and response terms reviewed
- [ ] Every assumption and decision above settled

## 12. AIO-58 acceptance

| Item | Where | State |
|---|---|---|
| Telemetry requirements | Section 2 | Written |
| Alert severities | Section 3 | Written |
| Response boundaries | Sections 1 and 6 | Written |
| SLA assumptions | Section 4 | Written, decisions open |
| Monthly report schema | Section 9 | Written |
| Example client report | [Synthetic example](examples/continuous-assurance-monthly-report-synthetic.md) | Written, **review open** |
| Provider and tenant connector evidence | Section 11 | **Open** |
| Alert routing evidence | Section 11 | **Open** |
