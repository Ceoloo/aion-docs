# Monthly Assurance Report: Synthetic Example

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.
>
> Written by hand to show the layout for AIO-58. No software produced it, and the
> service is [not ready to sell](../continuous-assurance-managed-service.md).
> Layout: [report template](../continuous-assurance-monthly-report-template.md).

## Cover

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| Field | Value |
|---|---|
| Client | Pretend Pines Electrical (invented), 18 staff |
| Period | 2026-11-01 to 2026-11-30 |
| Prepared | 2026-12-02 by "Example Operator" |
| Standard version | Security Infrastructure Standard v1.1 |
| Cover hours | Example only: working days, 09:00 to 17:00 local time |
| Earlier report | None. This is the first month. |

All times are local to the invented client. Evidence locations use the reserved
`.example` ending and do not open.

## 1. Summary

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

We had evidence for 10 of the 13 checks in scope. Six passed and four failed. We
could not check the other three, so we cannot tell you whether they are fine.

| Checks in scope | Pass | Fail | Unknown | Error |
|---|---|---|---|---|
| 13 | 6 | 4 | 3 | 0 |

| Findings | Critical | High | Medium |
|---|---|---|---|
| Open on 30 November | 0 | 3 | 1 |
| Closed in November | 1 | 0 | 0 |

One urgent issue came up and was fixed: a new admin account without strong
sign-in. One finding is overdue: two connected apps have no owner.

**Decisions we need from you**

1. Who owns the two connected apps in F-103?
2. When can we rehearse a restore? The last one was 14 August.
3. Will you give us view-only access to the device protection console?

## 2. What we checked

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| Check | What it looks at | Control | Source | Last observed | Status | Severity |
|---|---|---|---|---|---|---|
| CA-EXP-01 | Unexpected public systems | SIS-CA-03 | Outside scan of 2 agreed domains | 30 Nov | pass | - |
| CA-EXP-02 | Certificates close to expiry | SIS-CA-03 | Outside scan of 2 agreed domains | 30 Nov | pass | - |
| CA-ID-01 | Admins without strong sign-in | SIS-HI-01 | Sign-in system export | 30 Nov | pass | - |
| CA-ID-02 | Risky or old sessions | SIS-HI-05 | Sign-in system export | 30 Nov | pass | - |
| CA-ID-03 | New app approvals | SIS-HI-03 | App approval export | 30 Nov | **fail** | high |
| CA-CT-01 | Keys and tokens against your list | SIS-CT-01 | Token list and live grants | 30 Nov | **fail** | high |
| CA-CL-01 | Cloud settings against baseline | SIS-CL-01 | Settings export | 29 Nov | pass | - |
| CA-CL-02 | Outside sharing and standing admins | SIS-CA-03 | Sharing export | 29 Nov | **fail** (exception) | medium |
| CA-CL-03 | Activity log kept 180 days | SIS-CL-04 | Not provided | Never | **unknown** | - |
| CA-BK-01 | Backups on time | SIS-BK-01 | Backup job report | 30 Nov | pass | - |
| CA-BK-02 | Restore tested within 90 days | SIS-BK-03 | Restore record | 29 Nov | **fail** | high |
| CA-RT-02 | Device protection coverage | SIS-DV-01 | No access | Never | **unknown** | - |
| CA-VN-01 | Critical flaws on exposed systems | SIS-CA-03 | No scanner connected | Never | **unknown** | - |

## 3. What we do not know

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| Check | Why | Since | What is needed | Owner |
|---|---|---|---|---|
| CA-CL-03 | The log setting was not in the export we received | 1 Nov | A settings export from the admin console | Client IT contact |
| CA-RT-02 | We have no access to the device protection console | 1 Nov | View-only access | Client owner |
| CA-VN-01 | No scanner covers your public systems | 1 Nov | A choice of scanner, or your host's patch record | Client owner |

Also unknown:

- Whether anyone misused the admin account in F-101 before it was fixed. The
  sign-in log shows only expected activity, but we did not examine any device.
- Anything about systems you have not told us about.

## 4. Open findings

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| ID | Check | Severity | Opened | Age on 30 Nov | Due | Owner | Next step | Evidence |
|---|---|---|---|---|---|---|---|---|
| F-103 | CA-CT-01 | high | 3 Nov | 27 days | 24 Nov, **6 days overdue** | Office manager | Name an owner for two connected apps, or disconnect them | cae_SYN-006 |
| F-104 | CA-BK-02 | high | 15 Nov | 15 days | 6 Dec | Client IT contact | Rehearse a restore. Last one was 14 Aug, 107 days before the 29 Nov check. | cae_SYN-010 |
| F-102 | CA-ID-03 | high | 18 Nov | 12 days | 9 Dec | Client IT contact | Review a scheduling app that can read all mail | cae_SYN-005 |
| F-105 | CA-CL-02 | medium | 8 Nov | 22 days | Exception to 15 Dec | Estimating lead | Remove outside access to 3 job folders | cae_SYN-008 |

## 5. Changes since last month

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

This is the first report, so there is nothing to compare. The baseline is the
state on 1 November.

## 6. Incidents

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

One urgent finding was handled. We found no sign that it was used against you.
That is not proof that it was not.

**F-101: new admin account without strong sign-in** (CA-ID-01, critical)

| When | What happened |
|---|---|
| Thu 12 Nov, 09:10 | A new-admin alert triggered an extra check, which failed. The account had been created that morning. |
| 09:40 | Operator called the client contact, 30 minutes later |
| 10:25 | Client approved pausing the account |
| 10:35 | Client's IT contact paused it |
| Fri 13 Nov, 11:00 | Strong sign-in set up, account switched back on by client IT |
| Sat 14 Nov, 06:00 | Daily check passed. Finding closed. |

## 7. Exceptions

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| Finding | Reason | Temporary protection | Approved by | Approved | Expires |
|---|---|---|---|---|---|
| F-105 | A project partner needs the folders until handover | View-only links, named people | Client owner | 10 Nov | 15 Dec |

If the folders are still shared on 15 December, F-105 becomes overdue. It does not
renew by itself. The expiry warning was sent on 1 December.

## 8. Fixes checked

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| Finding | Approved by | Fixed | Re-check | Result |
|---|---|---|---|---|
| F-101 | Client owner | 13 Nov | 14 Nov, cae_SYN-011 | pass |

## 9. Restore rehearsals

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| System | Last rehearsal | Result | Age on 30 Nov | Next due |
|---|---|---|---|---|
| Shared files | 14 Aug 2026 | Worked, 40 minutes | 108 days | Was due 12 Nov, overdue |
| Accounting system | No record | Unknown | Unknown | As soon as possible |

Backups are running on time (CA-BK-01). That does not show they can be restored.

## 10. Decisions made

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| Date | Decision | By |
|---|---|---|
| 10 Nov | Approved the F-105 exception | Client owner |
| 12 Nov | Approved pausing the F-101 account | Client owner |

AION made no changes to client systems this month.

## 11. Service limits

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

- 13 of 37 catalog checks were in scope. The other 24 were not looked at.
- Not in scope: AI system checks (none in use), supply-chain and certificate-issuer
  checks, website and network controller checks, remote-access path tests, the
  protected backup copy, the ransomware practice and wider ransomware check,
  searches for exposed secrets, and lower-severity flaws.
- Checks only read information. Nobody tried to break in.
- Response aims met: 1 of 1 critical (30 minutes), 3 of 3 high. No alerts arrived
  outside cover hours.
- This report describes what was observed. It is not a certificate, an audit
  opinion, or a statement that you meet any law, standard or insurance term.

## 12. Next 30 days

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| Action | Owner | By |
|---|---|---|
| Name an owner for the two apps, or disconnect them (F-103) | Office manager | 4 Dec |
| Rehearse a restore of shared files and accounting (F-104) | Client IT contact | 6 Dec |
| Decide on the scheduling app (F-102) | Client IT contact | 9 Dec |
| End outside folder sharing (F-105) | Estimating lead | 15 Dec |
| Give view-only console access and send the log setting | Client owner | 18 Dec |

## 13. Evidence index

> **SYNTHETIC EXAMPLE.** Invented company, invented results. Not a client report.

| Evidence ID | Check | Observed at | Location |
|---|---|---|---|
| cae_SYN-001 | CA-EXP-01 | 30 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-001` |
| cae_SYN-002 | CA-EXP-02 | 30 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-002` |
| cae_SYN-003 | CA-ID-01 | 30 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-003` |
| cae_SYN-004 | CA-ID-02 | 30 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-004` |
| cae_SYN-005 | CA-ID-03 | 30 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-005` |
| cae_SYN-006 | CA-CT-01 | 30 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-006` |
| cae_SYN-007 | CA-CL-01 | 29 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-007` |
| cae_SYN-008 | CA-CL-02 | 29 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-008` |
| cae_SYN-009 | CA-BK-01 | 30 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-009` |
| cae_SYN-010 | CA-BK-02 | 29 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-010` |
| cae_SYN-011 | CA-ID-01 (F-101 re-check) | 14 Nov 06:00 | `https://evidence.example/synthetic/cae_SYN-011` |
| cae_SYN-012 | CA-ID-01 (F-101 opened) | 12 Nov 09:10 | `https://evidence.example/synthetic/cae_SYN-012` |

The three unknown checks have no evidence, so they have no entry.
