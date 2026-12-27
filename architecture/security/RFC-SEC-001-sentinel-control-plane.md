# RFC-SEC-001 Sentinel: Identity Verification Boundary

- **Status:** Proposed, except the [ownership decision](#ownership-decision-2026-12-27), which is Accepted
- **Linear:** AIO-164, AIO-165
- **Follows:** [ADR-021](../../adr/ADR-021-sovereign-agent-platform-boundaries.md)
- **Dependencies:** AIO-45, AIO-66, AIO-150, AIO-160, AIO-162, AIO-163

The file name keeps the original title, "Sentinel Control Plane", so existing links work.

## Ownership decision (2026-12-27)

**Accepted by CEO LOO on 2026-12-27.** Sentinel verifies identity only. Core owns policy.

An earlier draft of this RFC called Sentinel the "policy, identity and governance control plane". That conflicted with ADR-021 (Accepted), which gives policy, risk and approvals to Core. The earlier wording is withdrawn. ADR-021 is unchanged.

| Component | Owns | Does not |
|---|---|---|
| Sentinel | Verifying identity and identity signals, at the trusted Runtime boundary | Decide policy, grant permissions, approve or dispatch |
| Core | Policy decisions, risk, authority and approval contracts | Execute actions or store records |
| Runtime | The only state-changing execution; enforces Core's decision | Let another component decide in its place |
| AION Data | Canonical evidence and durable records | Treat a record as permission |
| Agent OS | Proposing actions | Authorize them |
| Command Center | Read-only projections and scoped human approvals, sent through Runtime | Bypass Runtime |

**Why:** one component decides, so two sources of permission never have to agree. The policy engine is already in Core.

**Name in the product:** a screen called Sentinel may show identity, policy, approvals and evidence together ([RFC-SEC-011](RFC-SEC-011-native-sentinel-shell.md)). The name does not move policy ownership to Sentinel.

**Reopen this if** Sentinel is to be offered to customers who do not run AION Core. That needs a new ADR.

## Rules (proposed)

- No gateway, UI or assurance path bypasses Runtime.
- Default deny. Fail closed when identity, policy or evidence is missing, stale or unavailable.
- Versioned policy, explicit reason codes, revocation and audit correlation.

## Release gates (proposed)

Negative tests, tenant isolation, replay rejection, no direct side effects, evidence correlation, rollback, and human approval for protected actions.

## Limits

The decision settles ownership only. It does not ratify the other RFC-SEC proposals, and it does not authorize implementation, deployment or production use.
