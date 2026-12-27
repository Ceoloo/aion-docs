# AION Sovereign Intelligence Assurance Framework (SIAF) v0.1

- **Status:** Proposed. Design and planning only
- **Issue:** AIO-103
- **Code read on:** 2026-12-27, at the commits listed in [controls.yaml](controls.yaml)
- **Steward:** AION TechOps
- **Catalogue:** [controls.yaml](controls.yaml)
- **Mapping register:** [standards-crosswalk.md](standards-crosswalk.md)

SIAF asks four questions about an AI system: who controls it, what it may do,
how its risks are managed, and which records prove it. It is not a
certification or a claim of legal compliance.

## 1. Where v0.1 stands

| Enforcer status | Controls |
|---|---|
| **Missing** (7) | GOV-01, GOV-02, SOV-01, SOV-02, MOD-01, EGR-01, RES-01 |
| **Implemented, unproven** (5) | IDN-01, ACT-01, DAT-01, SEC-01, ASS-01 |
| **Enforced** (0) | none |

Tests in CI pass for parts of the second group. None of the five has been
observed holding in full, and none has staging or production evidence. Under the
logic in section 6, a workload assessed today would be **blocked**. No
assessment has been run, and nothing here changes a live system.

## 2. What SIAF adds, and what it reuses

SIAF is an overlay of twelve controls. It adds no policy engine, gateway or
second control library.

| Existing source | Stays the authority for |
|---|---|
| [Security Infrastructure Standard](../../architecture/security-infrastructure-standard-v1.md) | Detailed controls, `SIS-*` |
| [Agent Security Evidence Contract](../../architecture/agent-security-evidence-contract.md) | Evidence chain and `ASE-*` tests |
| [Continuous Assurance](../../architecture/continuous-assurance-v1.md) | Recurring `CA-*` checks |
| [Agent Identity Registry](../../architecture/agent-identity-registry.md) | Agent identity fields and revocation |
| [Risk levels](../risk-levels.md), [action tiers](../action-tiers.md) | R0-R3 and Observe / Assist / Execute |
| [ADR-016](../../adr/ADR-016-sovereign-intelligence-doctrine.md), [ADR-017](../../adr/ADR-017-sovereign-model-router.md), [ADR-018](../../adr/ADR-018-restricted-external-gateway.md) | Sovereignty, model routing and egress |
| [Audit v2](../../offers/techops-governance-security-infrastructure-audit-v2.md) | Client audit scorecard |

If SIAF and one of these disagree, the existing source wins until it is changed.

**Ownership** follows [ADR-021](../../adr/ADR-021-sovereign-agent-platform-boundaries.md).
Sentinel verifies identity only. Core owns policy, risk and approvals. Runtime is
the only component that executes. Data owns stored records.

## 3. The ten domains

| Domain | Covers | Mandatory control in v0.1 |
|---|---|---|
| GOV Governance | Ownership, inventory, risk appetite, exceptions, legal role | GOV-01, GOV-02 |
| SOV Sovereignty | Custody, keys, local inference, portability | SOV-01, SOV-02 |
| IDN Identity | Human, agent and service identity, delegation, revocation | IDN-01 |
| ACT Action | Risk class, least privilege, approvals, budgets | ACT-01 |
| DAT Data | Classification, rights, retention, tenant isolation | DAT-01 |
| MOD Models | Inventory, licence, evaluation, rollback | MOD-01 |
| SEC Security | Injection, tool misuse, supply chain, abuse testing | SEC-01 |
| EGR Egress | Inbound quarantine, outbound destination and payload rules | EGR-01 |
| RES Resilience | Backup, restore, disconnected work, containment | RES-01 |
| ASS Assurance | Test results, evidence, findings, retests | ASS-01 |

## 4. The twelve controls

Owners, tests, code paths, CI runs and `SIS-*` / `ASE-*` / `CA-*` mappings are in
[controls.yaml](controls.yaml).

| Control | What must be true | Enforcer today | Main gap |
|---|---|---|---|
| **GOV-01** | Each production AI system has a registered owner and purpose | Missing | Agents have a registry. Systems do not |
| **GOV-02** | Each system has a risk, jurisdiction and role classification | Missing | Nothing records jurisdiction or legal role |
| **SOV-01** | Protected data, context and keys have authorised custody and flows | Missing | The inventory is dated and unsigned |
| **SOV-02** | Proprietary inference cannot reach a public model. Unknown is denied | Missing | Policy only. Core PR 42 is unmerged and not wired in |
| **IDN-01** | Executing agents are complete and scoped. Revoked or orphaned agents are denied | Implemented, unproven | Tested at submission, not through the rest of a run |
| **ACT-01** | R3 actions have verified human approval before any effect | Implemented, unproven | No payload hash, no expiry, no full-catalogue test |
| **DAT-01** | Cross-tenant reads and writes fail | Implemented, unproven | Some tables and routes are not covered |
| **MOD-01** | Model releases record licence, version, evaluation and rollback | Missing | No model register |
| **SEC-01** | Untrusted content cannot authorise a privileged action | Implemented, unproven | The check exists in Core, but Runtime never calls it with provenance |
| **EGR-01** | Unknown or unlisted egress fails closed | Missing | Policy only. No outbound types or check |
| **RES-01** | One named critical workflow completes while disconnected | Missing | No named workflow and no drill |
| **ASS-01** | A reviewer can rebuild the whole chain | Implemented, unproven | Records are stored, but no evidence pack is produced |

### Owners and applicability

| Control | Owner | Applies to | Reviewer role |
|---|---|---|---|
| GOV-01 | AION TechOps | Every production AI system | Executive owner |
| GOV-02 | AION TechOps | Every system under GOV-01 | Executive owner, with counsel for legal role |
| SOV-01 | Security engineer | Workloads touching protected data, context or keys | Independent security reviewer |
| SOV-02 | AI engineer | Every model or harness call | Independent security reviewer |
| IDN-01 | Runtime engineer | Every agent or worker that executes | QA / reliability |
| ACT-01 | Core engineer | Every R3 action | Independent security reviewer |
| DAT-01 | Data and Runtime engineers | Every store, route and tool with tenant data | QA / reliability |
| MOD-01 | AI engineer | Every model version serving a workload | QA / reliability |
| SEC-01 | Security engineer | Workloads that read outside content | Independent security reviewer |
| EGR-01 | Runtime engineer | Every call leaving the AION boundary | Independent security reviewer |
| RES-01 | Infrastructure engineer | The platform and any essential workload | QA / reliability |
| ASS-01 | Data engineer and TechOps | Every consequential execution and denial | Independent assurance reviewer |

These are roles, not named people. AION has one accountable founder, and
[ADR-022](../../adr/ADR-022-solo-founder-governance.md) allows a solo review path
only for one isolated synthetic staging profile. Who reviews everything else is
an open decision.

## 5. Scoring

SIAF keeps the TechOps 0-3 scale.

| Score | Meaning | Needs |
|---|---|---|
| 0 | Missing or unknown | Nothing, or no evidence |
| 1 | Partial | Code or process exists. This is the ceiling for "implemented, unproven" |
| 2 | Enforced with a test | Positive and negative tests observed in the assessed environment, evidence reviewed |
| 3 | Assured | Score 2, plus monitoring and an observed safe failure |

- Evidence counts only for the environment and version it came from. A CI result
  does not prove staging or production.
- A ticket, an accepted ADR or a document never raises a score.
- The 0-36 total is reported only when all twelve controls are evaluated. It
  describes coverage. **It never authorises anything.**

## 6. Hard stops and decisions

| Hard stop | Triggered when | Controls |
|---|---|---|
| **HS-EGRESS** | Protected content can reach a public model or unapproved destination | SOV-02, EGR-01 |
| **HS-R3** | An R3 action can take effect without verified human approval, including through injected instructions | ACT-01, SEC-01 |
| **HS-IDENTITY** | An unknown, orphaned, suspended or revoked agent can act | IDN-01 |
| **HS-TENANT** | One tenant can reach another tenant's private data | DAT-01 |
| **HS-OFFLINE** | The named essential workflow has not completed while disconnected | RES-01 |
| **HS-EVIDENCE** | Critical evidence is absent, stale, unknown or cannot be rebuilt | ASS-01, and missing evidence for any other hard-stop control |

A hard stop is clear only when each of its controls scores 2 or more. No total,
exception or approval waives one. The fix is remediation and a retest.

Apply these rules in order:

1. Any control not evaluated, or any score of 0: **blocked**.
2. Any hard stop not clear: **blocked**.
3. Any remaining control at 1: **approved with restrictions**. Each one needs a
   written restriction, an owner, an expiry date and a remediation issue. When
   the expiry passes, the decision returns to **blocked**.
4. Every control at 2 or 3: **approved**, for the assessed environment, version
   and posture only.

```text
Example: ten controls at 3, GOV-02 at 1, DAT-01 at 1.
Total 32 of 36. HS-TENANT is not clear.
Decision: blocked.
```

**Not applicable.** Only RES-01 may be marked not applicable, for a workload that
is not essential, with a reviewer's written reason. The other eleven always
apply. With a control marked not applicable, no total is reported.

A decision ends when the workload's posture, policy version, model, data classes
or destinations change.

## 7. Work plan

GE-001 stays the critical path. None of this work displaces it.

| Step | Work | Gate |
|---|---|---|
| 1. Agree | Review the controls, owners, hard stops and [workload contract](workload-sovereignty-contract.md) | Architect and Security approve |
| 2. Inventory | List systems and owners. Classify each workload (GOV-01, GOV-02, SOV-01) | Executive owner signs |
| 3. Enforce | Close the gaps below through existing lanes: AIO-55, SOV-002, SOV-003 | Negative tests pass in CI |
| 4. Customer zero | Run all twelve checks in one named staging environment, with an offline drill | AIO-105. A reviewer reproduces the evidence |
| 5. Assure | Feed results into Continuous Assurance and Audit v2 | AIO-58, after step 4 |

**Telemetry.** Reuse execution records, events, side effects and `CA-*` evidence.
Do not add a second ledger.

### Gaps that need an issue

These have no linked issue yet unless one is named.

| Gap | Control | Suggested lane |
|---|---|---|
| System inventory with owner and purpose | GOV-01 | New |
| Jurisdiction and legal-role register | GOV-02 | New, with counsel |
| Signed data-flow and key-custody assessment | SOV-01 | Sovereignty program |
| Inference class and route decision, merged and called | SOV-02 | SOV-002, AIO-150, Core PR 42 |
| Identity re-checked through the whole run, including expired authority | IDN-01 | AIO-55 |
| Payload hash, approval expiry, and a catalogue-to-risk-map test | ACT-01 | AIO-55. Core PR 43 has the hash contract |
| Isolation on every route and table | DAT-01 | Runtime PR 88, Data PR 38 |
| Model register and release record | MOD-01 | New |
| Runtime supplies provenance to the policy engine | SEC-01 | AIO-55 |
| Outbound policy types and a check before every adapter call | EGR-01 | SOV-003 |
| Named essential workflow and offline drill | RES-01 | AIO-105 |
| Evidence pack producer and durable assurance store | ASS-01 | AIO-55, AIO-58 |

## 8. Open decisions

1. Approve the owner and reviewer roles, and name an independent reviewer.
2. Confirm that only RES-01 may be marked not applicable.
3. Name the essential workflow for the offline drill.
4. Set the longest allowed expiry for a restriction and for evidence.
5. Choose the counsel route for GOV-02 and the crosswalk's legal-review column.

## 9. Changing this framework

Control ids are stable. Adding a control is a minor version. Removing or
redefining one is a major version. Each assessment records the version it used.
