# AION sovereign agent platform consolidation — proposal

Status: Proposed; decision owner: authorized AION maintainer / founder. Supersedes no accepted ADR. Scope: Agent OS, Compute, Action Engine, Data, Runtime, Infra and Sentinel, preserving Core.

## Target architecture

```mermaid
flowchart TD
 U[Human / product] --> A[Action Engine: intent queue]
 U --> R[Runtime: Execution Gateway]
 A --> R
 S[Sentinel: identity verification] --> R
 R --> K[Core: policy and orchestration]
 R --> D[Data: canonical persistence]
 K --> E[Agent OS: execution adapter]
 E --> C[Compute: admission and node execution]
 E --> R
 C --> E
 I[Infra: deployment and recovery] -. deploys artifacts .-> R & E & C & S
```

## Ownership and dependency decision
| Owner | Owns | Must not own |
|---|---|---|
| aion-core | Canonical command, actor, policy, risk and execution ports | Provider/DB SDKs |
| aion-runtime | Composition, command ingress, auth binding, adapter wiring | Policy or canonical schemas |
| aion-data | Canonical records, migrations, identity bindings, durable audit | Decision logic |
| AION-Agent-OS | Harness lifecycle, bounded task execution, checkpoint and worker protocol | Canonical gateway, approval authority, hardware reservation authority |
| aion-compute | Resource eligibility, node admission, allocation, local guard and evidence | Business authorization, agent task planning |
| aion-action-engine | Recommendations, action queue, context hydration, action-to-run correlation | Independent approval for governed side effects |
| AION-SENTINEL | Identity verification and security signals; integrates at trusted boundary | Granting Core permissions, canonical bindings, command dispatch |
| aion-infra | Deployment, private network, secrets, backup and recovery | Application logic; imports of runtime source |

Runtime may compose an Agent OS adapter through a versioned interface; satellites may call Runtime through HTTP. No reverse package imports, no cyclic service callbacks that block completion. Data implements Core ports. Infra consumes immutable artifacts. Any change to canonical contracts needs Core + Data + Runtime pin-lock review.

## Integration protocol (design, not existing endpoints)
1. Action Engine or product submits an existing serviceKey command to Runtime; Runtime derives principal and tenant server-side.
2. Core evaluates policy and approval; denied or pending work never dispatches.
3. Runtime passes a narrowly scoped execution grant to an Agent OS adapter only after approval; bind command digest, identity, run/execution, capability, deadline, budget and audience. Replay protection and revocation required. No raw user tokens forwarded.
4. Agent OS requests resource admission from Compute. Compute may reject, reserve atomically, or issue a fenced lease; it cannot elevate authority. Agent OS selects an approved harness; local guard validates before any execution.
5. Agent OS sends normalized, redacted evidence via an authenticated runtime adapter/report path (to be designed). Data records canonical outcomes; local journals remain subordinate.
6. External mutation uses Core-approved capability, stable idempotency key, provider reconciliation. Unknown completion is reconciliation_required, not success/retry. Action Engine reflects authoritative run state.

## Migration sequence and gates
- G0: ratify ownership in ADR and update dependency matrix; inventory public/private boundaries, existing releases and contract lock. No schema changes yet.
- G1: retain existing revenue production verification critical path; prove same-tenant approval, cross-tenant denial, current release SHA and cleanup. No competing gateway.
- G2: deterministic Agent OS adapter in local fixture, synthetic payload only; test grant validation, denial, expiry, cancellation and recovery. Compute remains inspect-only until explicitly approved.
- G3: local single-node compute allocation and fenced recovery in isolated staging; no remote dispatch. Test lease expiry, overcommit, stale telemetry, process crash and reconciliation.
- G4: Action Engine shadow correlation to Runtime (no mutation); durable mapping, duplicate submission, permission and tenant isolation tests; reconcile before switching queue execution.
- G5: opt-in Sentinel staging integration; verify issuer/audience/signature, expiry, disabled bindings, cross-tenant denial, rotation, no fallback. Runtime and Data migrations require security review.
- G6: provision private staging via Infra; pinned image digests, signed artifacts/SBOM, default-deny networking, encrypted backups, restore drill, rollback and maintainer approval. Only then evaluate production pilot.
- G7: second authorized node, network partition, fencing, local-first execution, measured outcome and cost. Keep remote execution disabled until acceptance evidence exists.

## Release policy
Each gate records exact commits, test logs, artifact digest, reviewer, environment, result and rollback/reconciliation plan. Proposed features default disabled. Existing deployment contract and release verification remain authoritative. No private implementation details, host identifiers, credentials, or customer traces in public repositories. Security-sensitive design stays in access-controlled review.

## Cross-repository invariants
- Proposed architecture; requires ratification in aion-docs before implementation or activation. Existing ADR-002, ADR-003, ADR-016 and platform contract lock remain binding.
- Core decides; Runtime is the sole governed command ingress; Data persists canonical truth. Satellites are authenticated clients/adapters, never alternative authorization authorities.
- Use existing tenant, actor, run, execution and approval identifiers and pinned contracts. Never trust client-asserted tenant or role. Fail closed on missing/stale authority; no public inference for protected data.
- No production activation, migration, remote execution, or credential changes are authorized by this document.
- Shared proposal: https://github.com/Ceoloo/aion-docs/blob/architecture/sovereign-platform-consolidation/architecture/agent-platform-consolidation.md
