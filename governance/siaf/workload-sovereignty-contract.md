# Workload Sovereignty and Evidence Contract

- **Status:** Proposed. Design only
- **Issue:** AIO-104 · **Framework:** [framework-v0.1.md](framework-v0.1.md) (AIO-103)
- **Code read on:** 2026-12-27. Core `696c16a`, Runtime `2f6245a`, Data `218379d`
- **Follows:** [ADR-016](../../adr/ADR-016-sovereign-intelligence-doctrine.md),
  [ADR-017](../../adr/ADR-017-sovereign-model-router.md),
  [ADR-018](../../adr/ADR-018-restricted-external-gateway.md),
  [ADR-021](../../adr/ADR-021-sovereign-agent-platform-boundaries.md)

This contract says how to classify a workload, what each class allows, and which
metadata proves a decision. It adds no schema, policy engine or gateway. Names
marked *proposed* do not exist in code.

## 1. Two separate questions

| Question | Answered by | Values |
|---|---|---|
| How damaging is this action? | [Action risk](../risk-levels.md) | R0, R1, R2, R3 |
| Where may this data and processing go? | Sovereignty posture *(proposed)* | Four profiles below |

Neither is derived from the other, and both apply. An R1 summary of a private
document may still need private processing. An R3 publication of public text
still needs human approval, even in the most open posture. **The stricter result
wins.**

A posture can only tighten ADR-017 and ADR-018. It can never allow something they
deny.

## 2. The four profiles

Pick the least restrictive profile that still covers the data, impact and
jurisdiction. If any of these is unknown, use `isolated_sovereign` until it is
classified.

| Profile *(proposed)* | Use for | Public models | Business systems (SoE) | Other external calls |
|---|---|---|---|---|
| `public_safe_external` | Public, synthetic or scrubbed content only | `non_proprietary`, through ADR-018 | Denied | Allowlisted, class `none` |
| `controlled_hybrid` | Mixed work with small, authorised exports | `non_proprietary`, through ADR-018. Proprietary stays private | Named providers, class `soe_authorized` | Allowlisted, class `none` |
| `sovereign_private` | Private data, logic and inference | Denied for every class | Denied | Encrypted backup and ops alerts, class `none` |
| `isolated_sovereign` | Highest criticality or strict jurisdiction | Denied | Denied | Denied. Offline backup only |

"Named providers" means the ADR-018 allowlist. AION's own CRM records are not
external.

### What to check in each profile

| Dimension | `public_safe_external` | `controlled_hybrid` | `sovereign_private` | `isolated_sovereign` |
|---|---|---|---|---|
| **Territorial:** where data, backups, logs and weights sit | Record provider region | Record region for every export | AION-controlled locations only | One named location, no transfer |
| **Operational:** who holds keys, access and shutdown | AION can stop the flow | AION holds keys. Provider access is scoped | AION holds keys, access and shutdown | As before, with separate identities and network |
| **Technological:** model, licence, export, rebuild | Provider can be replaced | Private route exists for proprietary work | Local or private model with a recorded licence | Can be rebuilt with no outside service |
| **Legal:** jurisdiction, contract, provider or government access | Provider terms reviewed | Terms and processing role reviewed per provider | Hosting jurisdiction reviewed | Counsel review before use |

## 3. Classification decision table

`inferenceClass` comes from ADR-017 and `ipExposureClass` from ADR-018.

| Content | `inferenceClass` | `ipExposureClass` | `public_safe_external` | `controlled_hybrid` | `sovereign_private` | `isolated_sovereign` |
|---|---|---|---|---|---|---|
| Public, synthetic or scrubbed | `non_proprietary` | `none` | Public or private model | Public or private model | Private model | Private model |
| CRM or commerce fields for a named provider | `proprietary` | `soe_authorized` | Deny | Named provider only. Private model | Private model, no export | Private model, no export |
| Company IP, transcripts, customer memory, internal documents | `proprietary` | `proprietary` | Deny | Private model, no export | Private model, no export | Private model, no export |
| Credentials, keys, tokens | never sent to a model | `proprietary` | Deny | Deny | Deny | Deny |
| Encrypted backup | not inference | `none` | Allowlisted store | Allowlisted store | Allowlisted store | Deny |
| Not classified | `unknown` | `unknown` | Deny | Deny | Deny | Deny |

**Payload scope.** Every allowed export names its exact fields, provider,
capability, tenant and purpose. Anything not listed is removed or denied. If no
private model is available, a proprietary request fails. It never falls back to a
public one.

**Provider access.** Runtime makes the call with credentials the agent never
sees. Access is scoped to one tenant and capability.

### Approvals

| Action risk | Any posture | Extra rule from posture |
|---|---|---|
| R0, R1 | No approval needed within policy | A new destination or exported field needs Security approval first |
| R2 | By policy | The same |
| R3 | Verified human approval, always | The approver also sees destination, exported fields and posture |

Approval cannot turn a denied export into an allowed one. ADR-017 permits only a
time-limited exception ADR for that. Moving a workload to a less restrictive
profile needs an Architect and Security decision.

## 4. What exists today

| Name in AIO-104 | Where it is | Gap |
|---|---|---|
| `AgentActor` | Core `src/contracts/actor.ts:62` | No posture field. Expiry exists only on `delegatedAuthority`, and Runtime does not pass that authority to the policy engine |
| `riskLevel` | Core `src/contracts/risk.ts:24`, raised only by `src/policy/risk-evaluator.ts` | Runtime's risk map and the service catalogue are separate lists, with no test that they agree |
| `actionTier` | Core `src/contracts/action-tier.ts:11` | Optional on an agent, and not every execution path applies the check |
| Data classes | Core `allowedData`, `src/contracts/actor.ts:102`; `resourceDataClasses`, `src/contracts/scope.ts:78` | Free text with no shared list. Runtime does not send `resourceDataClasses`, so the check is skipped |
| `inferenceClass` | **Not on Core main.** ADR-017 only | Proposed in Core PR 42 at `d85a4c6`. Not wired in |
| `ipExposureClass` | **Not in code.** ADR-018 only | No type and no open PR found |
| `OutboundPolicyDecision` | **Not in code.** ADR-018 only | Same. Core PR 42 says a public adapter cannot be finished without it |
| External side effects | Core `src/contracts/external-side-effect.ts:42`; Data `migrations/0008_external_side_effects.sql` | Records CRM writes. Has no exposure class, policy version or denied attempts |
| Audit ledger | Core `ExecutionObject`, `src/contracts/execution.ts:85`; Data `executions` and `events` | Links actor, tenant, approval and outcome. No posture or route |
| `policyVersion` | Core `src/contracts/actor.ts:112` and `agent-security-evidence.ts:85` | `PolicyDecision` (`src/contracts/policy.ts:51`) carries `policyId`, not a version. The agent's pinned version is not proof of the version evaluated |
| Evidence pack | Core `src/contracts/agent-security-evidence.ts:79` | Nothing produces it. Runtime's Core pin `7eca6a2` does not include it |
| Assurance evidence | Core `src/contracts/continuous-assurance.ts:162`; Runtime `src/assurance.ts` | Kept in process memory and lost on restart |

**Who owns new fields.** Core owns every type and rule above. Data stores them.
Runtime enforces them. Sentinel supplies verified identity and nothing else.
Decide on PR 42 before adding an inference type, and extend
`AgentSecurityEvidence` or `AssuranceEvidence` before creating a new record.

## 5. Evidence metadata

Evidence holds ids, codes, hashes and links only. It never holds prompts,
payloads, secrets, tokens or customer data. Reports for third parties carry the
same metadata with internal links removed.

| Field | Status | Source or rule |
|---|---|---|
| `evidenceId`, `tenantId`, `recordedAt`, `environment`, `executionId` | Exists | `AgentSecurityEvidence` |
| `policyVersion` | Exists on the pack | Must be the version evaluated, not the one pinned on the agent |
| Test method and result (`pass`, `fail`, `unknown`) | Exists | `verification`. `unknown` counts as a fail |
| `controlId` | *Proposed* | An id from [controls.yaml](controls.yaml), with the framework version |
| `testId` | *Proposed* | A `SIAF-*` or `ASE-*` id |
| `evidenceRef` | *Proposed* | Link or hash of the stored record. Never the content |
| `applicability` | *Proposed* | `applicable`, `not_applicable` or `undetermined`, with a reason |
| `reviewer`, `reviewedAt` | *Proposed* | Verified identity. Cannot be the producer |
| `expiresAt` | *Proposed* | After this the evidence counts as `unknown` |
| `remediationRef` | *Proposed* | Issue link. Required on `fail` |

The proposed fields need a Core change that Architect and Data approve first.
Retention is an open decision.

## 6. Sample decisions

"Traced" means the rule was read in code and the named test passed in Core's suite
at `696c16a` (247 of 247 tests).

| # | Input | Expected | Today |
|---|---|---|---|
| D1 | `inferenceClass=proprietary`, backend `public_frontier`, any posture, any risk | **DENY**, reason `PROPRIETARY_EGRESS_PROHIBITED` *(proposed)*. No network call | **No code on main.** Core PR 42 has a similar rule, not wired in |
| D2 | R3 action, no approval, any posture | **DENY the effect.** Nothing runs until a human approves | Traced. Core returns `REQUIRE_APPROVAL`, not `DENY`, and the run waits. `policy-engine.ts:862`, `tests/policy/policy-engine.test.ts` |
| D3 | Agent of tenant A, resource of tenant B | **DENY**, whatever the permissions or approval | Traced. `policy-engine.ts:283`, `tests/policy/authorize-isolation.test.ts`. Not proven on every route |
| D4 | Agent `revoked` or `suspended` | **DENY**, at every step of a run | Traced at submission. `policy-engine.ts:337`, Runtime `src/auth/resolve-actor.ts:75`, `tests/policy/agent-registry-policy.test.ts`. Later steps are not proven |
| D5 | Agent whose delegated authority has expired | **DENY** | Traced in Core only. `policy-engine.ts:404`, `tests/policy/authority-delegation.test.ts`. Runtime does not pass the authority |
| D6 | Approval that is expired, already used, or for another execution | **DENY** | Traced. `policy-engine.ts:797`, `tests/policy/authorize-isolation.test.ts`. Approvals are created with no expiry |
| D7 | R2 action driven by text from an untrusted document | **DENY** | Traced in Core only. `policy-engine.ts:368`, `tests/policy/authority-delegation.test.ts`. Runtime does not pass provenance |
| D8 | `ipExposureClass=unknown`, any destination | **DENY** | **No code** |

One allowed case, for contrast: a `non_proprietary` request in
`controlled_hybrid`, R1, to an allowlisted public model, is **allowed**. It
records class, provider, policy version and tenant. No code does this today.

## 7. Control seams

Each control fails closed as shown. "Today" states are in
[controls.yaml](controls.yaml).

| Control | Producer | Consumer | Enforcement seam | Evidence method | Fail-closed result |
|---|---|---|---|---|---|
| GOV-01 | TechOps | Assessment | Inventory review *(to build)* | Inventory export | Blocked |
| GOV-02 | TechOps, counsel | Assessment, posture choice | Assessment review *(to build)* | Signed assessment | Blocked |
| SOV-01 | Security | Assessment | Flow review *(to build)* | Signed flow and key map | Blocked |
| SOV-02 | Core router *(PR 42)* | Runtime | Before any model call *(to build)* | Route decision, denial test | Deny, no call |
| IDN-01 | Core registry rule, Data | Runtime | Actor resolution and `authorize` | Registry export, revoke test | Deny |
| ACT-01 | Core policy and approval gate | Runtime | Orchestrator, before the adapter | Policy trace, approval test | Wait, no effect |
| DAT-01 | Core tenant rule, Data row policies | Runtime | `authorize`, gateway and database | Two-tenant negative tests | Deny, or no rows |
| MOD-01 | AI engineer | Core router *(PR 42)* | Model selection *(to build)* | Model card, evaluation | Model cannot be selected |
| SEC-01 | Runtime, which labels the source *(to build)* | Core policy | `authorize` provenance check | Injection tests | Deny |
| EGR-01 | Core outbound rule *(to build)* | Runtime | Before every adapter call *(to build)* | Outbound decision, denial test | Deny, no call |
| RES-01 | Infrastructure | Assessment | Offline drill *(to build)* | Drill record | Blocked |
| ASS-01 | Runtime *(to build)*, Data | Reviewer, Continuous Assurance | Evidence completeness rule | Rebuild one allow and one denial | Counts as `unknown`, blocked |

Enforcement work goes through AIO-55, SOV-002 and SOV-003, not a new service.

## 8. Open decisions

1. Approve the four profiles, the decision table and the split between risk and
   posture.
2. Choose where posture lives: on the system record, the agent, or both.
3. Agree one shared list of data classes to replace free text.
4. Decide whether `isolated_sovereign` may keep an encrypted off-site backup.
   This draft says no.
5. Make a missing R3 approval a `DENY`, or keep `REQUIRE_APPROVAL`. This draft
   keeps the code, because the effect is stopped either way.
6. Set evidence retention and expiry.
