# TechOps Security Offers

- **Status:** Draft for review (AIO-52). Not approved for quoting.
- **Date:** 2026-12-27
- **Prices:** left blank on purpose. See [price notes](techops-security-offer-readiness.md#prices).
- **Why each readiness line says what it says:** [readiness evidence](techops-security-offer-readiness.md)

Five offers that build on each other. Start with the audit. Buy the next one
only if the audit shows you need it. You can stop after any step and keep
everything you have paid for.

| # | Offer | In one line | Can you buy it today? |
|---|---|---|---|
| 1 | [Security and governance audit](#1-security-and-governance-audit) | Find out where you stand | **Can be delivered today** |
| 2 | [Secure digital foundation](#2-secure-digital-foundation) | Fix logins, devices, sharing and backups | **Needs staging proof first** |
| 3 | [Secure AI execution](#3-secure-ai-execution) | Let AI do real work, with approvals and an off switch | **Not ready to sell** |
| 4 | [Continuous assurance](#4-continuous-assurance) | Check each month that the fixes are still in place | **Not ready to sell** |
| 5 | [Vertical add-ons](#5-vertical-add-ons) | Extra checks for contractors, accountants, dealers and rentals | **Needs staging proof first** (audit questions only) |

What the three labels mean:

- **Can be delivered today:** the work has been done at least once with a
  written result, and it does not rely on unproven software.
- **Needs staging proof first:** the steps are written down, but there is no
  record of them being carried out. We run them on a test account first.
- **Not ready to sell:** it relies on software or operations that have not been
  proven outside development.

## Always decided by a person

These need a named person at your company to say yes each time, in every offer:

- paying, refunding, or changing bank details
- signing or changing a contract, price or financing term
- deleting data, or restoring over live data
- changing who has access, or turning a security setting off
- sending something to your customers, unless you approved that exact type of message
- switching an AI system on, or giving it more access

The rules behind this list are in [human gates](../governance/human-gates.md) and
the [financial action policy](../governance/financial-action-policy.md).

## 1. Security and governance audit

**Readiness: can be delivered today**, as hands-on work by a person. It has been
run once, on AION itself. No client delivery is on record yet.

| | |
|---|---|
| **Who it is for** | A business that wants a clear picture before spending on security or AI |
| **What we do** | Review logins, devices, network, cloud, data, backups, apps, automations and AI use. Score each from evidence. Anything we cannot see is scored 0 and listed as unknown. |
| **Not included** | Fixing anything, installing tools, breaking-in tests, legal or compliance opinions |
| **You receive** | Scorecard, short summary, list of findings, and a 30/60/90-day plan ([full pack](techops-governance-security-infrastructure-audit-v2.md#client-deliverable-pack-acceptance)) |
| **What we need from you** | An owner who can make decisions, view-only access or screen-shares, and a list of your main systems |
| **One-time part** | The audit. Price: ____ |
| **Recurring part** | None. A repeat audit is a new job. |
| **Proof you get** | Each score points to what we looked at and the date |
| **Next step** | Foundation if the basics have gaps. Nothing, if they do not. |
| **Extra approvals** | You approve what we may look at before we start |

## 2. Secure digital foundation

**Readiness: needs staging proof first.** The login and remote-access steps are
written down. There is no record of a full run, so we rehearse on a test account
before touching a client's. Device, network and backup work has audit checks but
no written delivery steps yet.

| | |
|---|---|
| **Who it is for** | A business whose audit found gaps in the basics, or that wants the basics right before using AI |
| **What we do** | Stronger sign-in, limits on which apps can connect, device protection, email protection, a list of every key and token with an owner, safer sharing, and a backup that has been test-restored. Based on [Identity Protection](techops-ai-era-identity-protection.md) and [Authentication Path Verification](techops-authentication-path-verification.md). |
| **Not included** | Ongoing monitoring, replacing your IT provider, license costs, factory or building control systems, AI automation |
| **You receive** | The agreed settings in place, a key and token list, a written "what to do if an account is taken over" page, and a restore test record |
| **What we need from you** | A finished audit, admin access to your email and file system, a staff contact, and a time window for changes |
| **One-time part** | Setup, scoped per job with the [scope template](implementation-scope-template.md). Price: ____ |
| **Recurring part** | None by default. Support hours are separate ([support tiers](support-tiers.md)). |
| **Proof you get** | A before-and-after record for each change, including a test that the wrong sign-in is refused |
| **Next step** | Stop here, or add continuous assurance once it is ready |
| **Extra approvals** | You approve each change that could lock someone out, and each restore test |

## 3. Secure AI execution

**Readiness: not ready to sell.** The design and much of the code exist. It has
not been proven in a staging or production system
([AIO-55](https://linear.app/aion-empire/issue/AIO-55) and
[AIO-136](https://linear.app/aion-empire/issue/AIO-136) are open). Please do not
quote it, promise a date, or show it as live.

| | |
|---|---|
| **Who it will be for** | A business with a solid foundation that wants AI to update records or schedule work, not only draft |
| **What it is meant to do** | Give each AI system its own identity and limits. Check every action against your rules. Ask a person before sensitive ones. Keep a record. Let you switch it off. See the [design](../architecture/secure-execution-layer-v1.md). |
| **Not included** | Unattended payments, contracts, tax filing or customer promises. AI connected straight to your bank. |
| **You would receive** | A list of AI systems with owners and limits, approval steps, an activity record, and a tested off switch |
| **What we would need from you** | Foundation complete, audit [hard stops](techops-security-agent-readiness-audit.md#automation-readiness-derived) cleared, and one named approver |
| **One-time part** | Setup for one agreed task at a time. Price: ____ |
| **Recurring part** | Hosting and support. Price: ____ |
| **Proof you would get** | For each action: who asked, which rule applied, who approved, what happened. Plus [refusal tests](../architecture/agent-security-evidence-contract.md#3-predeployment-security-tests-secure-ai-execution-acceptance) passed before launch. |
| **Next step** | Continuous assurance |
| **Extra approvals** | Every sensitive action is approved on its exact details. If the details change, it is approved again. |

## 4. Continuous assurance

**Readiness: not ready to sell.** Six of the 37 designed checks are connected,
all about AI systems rather than your logins, devices or backups. Results are
not stored permanently yet, and alerts have not been set up for clients.

| | |
|---|---|
| **Who it will be for** | A business that finished the foundation and wants to know it still holds |
| **What it is meant to do** | Regular view-only checks, a named person who follows up in working hours, and a monthly report |
| **Not included** | Round-the-clock cover, a staffed security center, breaking-in tests, repairs outside the agreement, any promise that nothing will go wrong |
| **You would receive** | A monthly report on what changed, what is open, what we could not check, and who does what next |
| **What we would need from you** | Foundation complete, view-only connections, and a contact who can act on urgent issues |
| **One-time part** | Connecting your systems and agreeing contacts. Price: ____ |
| **Recurring part** | Monthly checks, follow-up and report. Price: ____ |
| **Proof you would get** | Dated evidence behind every line in the report |
| **Next step** | A repeat audit once a year, or a specialist tester if you need one |
| **Extra approvals** | We recommend. You approve every change. |

More: [how the service would run](continuous-assurance-managed-service.md) and a
[made-up example report](examples/continuous-assurance-monthly-report-synthetic.md).

## 5. Vertical add-ons

**Readiness: needs staging proof first**, for the extra audit questions. They are
written but have no recorded run, so we try each set once on a made-up business.
Any part that uses AI execution or monthly assurance is **not ready to sell**,
because offers 3 and 4 are not.

An add-on goes on top of offers 1 to 4. It is not sold alone.

| | Contractors | Accountants | Dealers and rentals |
|---|---|---|---|
| **Who it is for** | Electrical and field-service firms | Tax, bookkeeping and accounting firms | Vehicle dealers and rental companies |
| **What it adds** | Field devices, job files, subcontractor access, purchasing | Client documents, AI use policy, two-person payment checks | Customer finance data, one source for prices, vendor access |
| **Not included** | Security for plant, building or charging equipment. We only list it. | Legal or regulatory opinions, tax filing | Card-payment certification, replacing your dealer system |
| **You receive** | Extra scores and findings, plus an optional [project reliability review](techops-contractor-project-reliability-assessment.md) | Extra scores and findings, plus a [draft AI policy](techops-accounting-ai-governance-policy-template.md) to review with your adviser | Extra scores and findings, plus a map of who may do what |
| **What we need** | A device and subcontractor list | A list of staff who handle client files | A named owner for prices |
| **One-time part** | Added to the audit. Price: ____ | Added to the audit. Price: ____ | Added to the audit. Price: ____ |
| **Recurring part** | None until offer 4 is ready | None until offer 4 is ready | None until offer 4 is ready |
| **Proof you get** | Evidence for each extra score | Evidence for each extra score | Evidence for each extra score |
| **Always a person** | Change orders, bills, payments | Payments, filings, bank detail changes | Financing, refunds, contracts, price overrides |
| **Next step** | The foundation gaps it finds | The foundation gaps it finds | The foundation gaps it finds |
| **Details** | [Contractor overlay](techops-secure-digital-contractor-infrastructure.md) | [Accounting overlay](techops-secure-accounting-ai-foundation.md) | [Dealer and rental overlay](techops-dealer-rental-security-overlay.md) |

## What we do not claim

- No offer here is a certification, or proof that you meet a law or standard.
- No offer promises that you will not have an incident.
- Work follows the [onboarding playbook](client-onboarding-playbook.md). Anything
  outside the signed scope needs a [change order](change-order-template.md).
