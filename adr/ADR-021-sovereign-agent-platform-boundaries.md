# ADR-021: Sovereign Agent Platform — Bounded Execution Components

- **Status:** Accepted (ownership and boundary decision; implementation and release gates remain open)
- **Date:** 2026-12-24 (ET)
- **Decision Owner:** Founder / CEO LOO
- **Related:** ADR-002, ADR-003, ADR-005, ADR-007, ADR-008, ADR-009, ADR-011, ADR-012, ADR-016, ADR-017, ADR-018, ADR-019, ADR-020

## Context

AION is integrating an agent harness, resource admission, a security identity verifier and operational action queues. They need interchangeable, governed interfaces without creating independent control planes or losing the existing canonical contract surface. The owner approved the boundaries and the order of review, not release pins, deployment or feature activation.

## Decision

1. **The six canonical repositories remain unchanged.** Docs governs standards; Core owns deterministic policy, authority, risk, approvals, canonical command/execution contracts and orchestration; Runtime is the sole governed ingress and composition root; Data owns persistence, canonical records, migrations and audit; Infra owns deployment and recovery; Products owns product workflows and interfaces. Products submit governed actions through authenticated Runtime APIs. Existing permitted contract-only build dependencies and product-local storage do not confer execution authority.
2. **Bounded components are not parallel planes.** Agent OS operates scoped execution harnesses under the existing Core `HarnessExecutionProvider` port composed by Runtime (ADR-011). Compute owns resource eligibility, reservation, fenced lease and node veto; it cannot authorize business actions. Sentinel verifies identity/signals at the trusted Runtime boundary; it does not grant Core permissions or dispatch. Action Engine remains the operational queue and typed Decision Plane satellite (ADR-009); probabilities, recommendations and local UX approvals never authorize mutations.
3. **Dependencies stay directed.** Core is provider- and database-neutral; Data implements Core ports; Runtime injects adapters. A logical execution flow is not a source import graph. Runtime may call a versioned Agent OS interface; scoped authenticated Agent OS-to-Compute resource admission does not establish execution authority. Sentinel verification may use the existing pinned trusted library at Runtime. Satellites consume authenticated APIs, not Core/Data internals, canonical SQL or direct external-provider mutation paths. Infra deploys immutable artifacts, not Runtime source. Retain ADR-004 Desks and ADR-020 Security ownership.
4. **Durable evidence is not authority.** Canonical external references, immutable connector intake receipts and execution/audit linkage are Data-owned. A receipt is neither a grant nor a command, run, dispatch or verified outcome. Operational queues, session/checkpoint journals and resource/lease journals remain subordinate and must not duplicate canonical facts. Runtime binds authenticated principal, tenant, actor, exact action, policy, approval when required, budget and scoped execution grant. Missing, stale or revoked authority fails closed. Stable correlation, no blind replay after uncertain outcomes, and explicit reconciliation are required. No grant format, endpoint, new service or schema is accepted by this ADR.
5. **Protected data stays within the approved local/sovereign boundary.** No public inference or unclassified egress for protected data, no raw ingress bearer or prompts propagated to workers. ADR-016/017/018 and ADR-012 apply, including default-deny runner egress, retention/redaction, auditable scope and separate human authorization. AION-NODE-001 is read-only inspection only; no live workload, remote dispatch, credentials or hardware changes are approved.
6. **Coordinated reconciliation before any release.** Preserve the currently consumed Continuous Assurance contracts while reconciling Core's divergent pin with current main and the candidate; verify reachable commits. Review migration 0016 before additive 0017–0019 and reconcile them against the canonical migration chain, including app/admin ACL, RLS, compatibility and rollback. Qualify one release set with matching Core/Data/Runtime/Products pins and exact immutable artifact digests; coordinate repo merges without changing serving pins until the coherent set is reviewed. Disposable CI is not authorized persistent staging. Staging requires independently verified isolated credentials/network/DB, restore and old-image/new-schema rollback proofs. Production requires the existing authorized maintainer and environment approvals plus actual serving and prior rollback digests and verified readiness.
7. **No change to independent gates.** GE-001 remains UNVERIFIED; its current checklist/manifest, access boundaries, live evidence and cleanup exception are authoritative until separately reviewed. CRM-001 Gates A–D, current GHL posture and Twenty cutover restrictions remain intact. ADR-019 customer/revenue entity schema work and any retarget of GE-001 require their independent approvals. Workspace ownership, overlapping application consolidation and other product proposals remain proposed, not silently accepted.

## Alternatives considered

- A new gateway or seventh canonical control/data plane: rejected; duplicates ADR-002/003/012 and creates conflicting authority.
- Promote the current candidate pins and green synthetic suites as an already qualified release: rejected; diverged Core lineage, migration order and independent staging/production evidence remain unresolved.
- Delay all boundary decisions until production is ready: rejected; ownership can be ratified now while technical gates remain visibly open.

## Consequences

This decision fixes architectural ownership and allowed interfaces. It does not approve every implementation proposal, ratify unrelated ADRs, complete G0, merge code dependencies, change contract locks, provision credentials, deploy or activate connectors. Teams can reconcile candidates in dependency order and prove the unchanged controls offline before asking for the next promotion decision.

## Implementation notes

See [the architecture](../architecture/agent-platform-consolidation.md), [dependency rules](../repositories/dependency-rules.md), and [implementation register](../roadmap/sovereign-platform-implementation-register.md). The register is an evidence/backlog record, not release authorization.
