# AION sovereign agent platform consolidation

Status: **Ownership and boundary direction accepted** in [ADR-021](../adr/ADR-021-sovereign-agent-platform-boundaries.md) by the Founder / CEO on 2026-12-24 (ET). The six canonical repositories and prior accepted ADRs remain binding. The protocol, implementation backlog, pin lock, migration review, staging and production gates below remain open; this is not a release decision.

## Target architecture (logical flow, not source imports)

```mermaid
flowchart TD
 U[Human / product] --> A[Action Engine: intent queue]
 U --> R[Runtime: sole governed ingress]
 A -->|authenticated intent| R
 S[Sentinel: identity verification] -->|trusted verifier| R
 R --> K[Core: policy and orchestration]
 R --> D[Data: canonical persistence]
 R -->|injected Core HarnessExecutionProvider / UHP adapter| E[Agent OS: bounded harness]
 E -->|scoped resource admission| C[Compute: local guard and resource lease]
 E -->|normalized evidence via adapter| R
 C -->|lease / veto| E
 I[Infra: deployment and recovery] -. deploys immutable artifacts .-> R & E & C & S
```

Core declares the execution port; Runtime composes its concrete adapter under ADR-011. Core does not import or call Agent OS/Compute, Runtime, Data or Sentinel directly. See [the canonical dependency rules](../repositories/dependency-rules.md).

## Ownership and dependency decision
| Owner | Owns | Must not own |
|---|---|---|
| aion-docs | Architectural authority, standards and accepted ADRs | Application code or release activation |
| aion-core | Canonical command, actor, deterministic policy, risk, approvals and execution ports | Provider/DB SDKs or direct satellite calls |
| aion-runtime | Composition, command ingress, auth binding, adapter wiring | Policy or canonical schemas |
| aion-data | Canonical records, migrations, identity bindings, audit, external references and inert intake receipts | Decision logic; no unapproved canonical CRM entity schema |
| aion-products | Product workflows and UI; authenticated Runtime client; permitted contract-only build dependencies / product-local storage | Parallel governance, direct governed provider mutations or canonical SQL |
| AION-Agent-OS | Harness lifecycle, bounded task execution, checkpoint and worker protocol | Canonical gateway, approval authority, hardware reservation authority |
| aion-compute | Resource eligibility, node admission, allocation, local guard and evidence | Business authorization, agent task planning |
| aion-action-engine | Recommendations, typed Decision Plane (ADR-009), action queue, context hydration, subordinate action-to-run correlation | Independent approval or authority for governed side effects |
| AION-SENTINEL | Identity verification and security signals; integrates at trusted boundary | Granting Core permissions, canonical bindings, command dispatch |
| aion-infra | Deployment, private network, secrets, backup and recovery | Application logic; imports of runtime source |

The six canonical repositories are Docs, Core, Data, Runtime, Infra and Products. Agent OS, Compute, Sentinel and Action Engine are bounded components outside that canon. Runtime composes an Agent OS adapter through a versioned interface; satellites consume authenticated Runtime APIs, not canonical DB internals. The scoped Agent OS-to-Compute resource-admission path is not a new governed ingress. The existing pinned Sentinel verifier can operate at Runtime's trusted boundary. No reverse package imports or cyclic service callbacks that block completion. Data implements Core ports and owns immutable receipt/reference and canonical execution linkage; local queue/checkpoint/lease journals are subordinate. Infra consumes immutable artifacts. Any contract or dependency change needs a coordinated Core + Data + Runtime + Products release-set review. The current pins remain unchanged.

## Integration protocol (design, not existing endpoints)
1. Action Engine or product submits an existing serviceKey command to Runtime; Runtime derives principal and tenant server-side.
2. Core evaluates policy and exact-action approval when required; denied or pending work never dispatches. An immutable intake receipt conveys no dispatch authority and records no business outcome.
3. Runtime composes the existing Core port and passes a narrowly scoped execution grant to its Agent OS adapter only after authority and required approval; bind command digest, identity, run/execution, capability, deadline, budget and audience. Replay protection and revocation required. No raw user tokens forwarded. Exact grant protocol remains to be reviewed; scope is not itself a new token or endpoint.
4. Agent OS requests resource admission from Compute. Compute may reject, reserve atomically, or issue a fenced lease; it cannot elevate authority. Agent OS selects an approved harness; local guard validates before any execution.
5. Agent OS sends normalized, redacted evidence via an authenticated runtime adapter/report path (to be designed). Data records canonical outcomes; local journals remain subordinate.
6. External mutation uses Core-approved capability, stable idempotency key, provider reconciliation. Unknown completion is reconciliation_required, not success/retry. Never infer external side effects from a receipt or model-test result. Action Engine reflects authoritative run state.

## Migration sequence and gates
- G0: ownership and dependency boundaries are accepted by ADR-021. **G0 remains open:** reconcile divergent reachable Core pin/Continuous Assurance contracts, inspect security and public/private boundaries, inventory existing release identities, review Data migration 0016 then 0017–0019 against canonical 0015, and qualify matching Core/Data/Runtime/Products dependency pins as one release set. No schema changes or pin promotion by this record.
- G1: retain existing revenue production verification critical path; prove same-tenant approval, cross-tenant denial, current release SHA and cleanup. No competing gateway.
- G2: deterministic Agent OS adapter in local disposable fixture, synthetic payload only; test grant validation, denial, expiry, cancellation and recovery. Compute and AION-NODE-001 remain inspection-only until separately approved. Disposable CI is not persistent staging or physical-node evidence.
- G3 (future gate; not approved): local single-node compute allocation and fenced recovery on an independently authorized node in isolated staging; no remote dispatch. Test lease expiry, overcommit, stale telemetry, process crash and reconciliation.
- G4: Action Engine shadow correlation to Runtime (no mutation); durable mapping, duplicate submission, permission and tenant isolation tests; reconcile before switching queue execution.
- G5: opt-in Sentinel staging integration; verify issuer/audience/signature, expiry, disabled bindings, cross-tenant denial, rotation, no fallback. Runtime and Data migrations require security review.
- G6 (future gate; not approved): provision separate private staging via Infra (standard gates, or the dedicated synthetic-only review procedure in [ADR-022](../adr/ADR-022-solo-founder-governance.md) if expressly selected and independently verified); verified environment identity, dedicated staging credentials/DB/network, exact candidate and previous rollback image digests, signed artifacts/SBOM, default-deny networking, encrypted backups, restore drill and old-image/new-schema compatibility proof. Separate production environment/maintainer authorization and actual readiness/digest verification remain required. Only then evaluate a production pilot.
- G7: second authorized node, network partition, fencing, local-first execution, measured outcome and cost. Keep remote execution disabled until acceptance evidence exists.

## Release policy
Each gate records exact commits, test logs, candidate and rollback artifact digests, reviewer, environment, result and rollback/reconciliation plan. Existing GE-001 checklist and release manifest stay authoritative and UNVERIFIED; CRM-001 gates A–D and current production GHL posture remain independent. The proposed GE-001 provider retarget and canonical CRM schema require separate review. Proposed features default disabled. Existing deployment contract and release verification remain authoritative. No private implementation details, host identifiers, credentials, or customer traces in public repositories. Security-sensitive design stays in access-controlled review.

## Cross-repository invariants
- Boundary direction is accepted by ADR-021; implementation, exact contracts, migrations and release-set qualification remain open. Existing ADRs and dependency rules remain binding; the historically proposed platform contract lock is not refreshed or ratified by this decision.
- Core decides; Runtime is the sole governed command ingress; Data persists canonical truth. Satellites are authenticated clients/adapters, never alternative authorization authorities.
- Use existing tenant, actor, run, execution and approval identifiers and pinned contracts. Never trust client-asserted tenant or role. Fail closed on missing/stale/revoked authority. Protected data stays inside the approved local sovereign boundary; no public inference, unclassified egress or runner fallback for protected work. ADR-012/016/017/018 controls remain mandatory.
- No production activation, migration, remote execution, or credential changes are authorized by this document.
- Decision: [ADR-021](../adr/ADR-021-sovereign-agent-platform-boundaries.md). See [the implementation register](../roadmap/sovereign-platform-implementation-register.md) for exact evidence and open review gates.
