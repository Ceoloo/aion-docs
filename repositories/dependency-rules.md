# Dependency Rules

This document answers the single most important operational question in AION:
**"where does this code belong, and what may it depend on?"** These rules exist
to prevent the drift that caused the
[greenfield reset](../adr/ADR-001-greenfield-reset.md).

## Allowed dependency direction

```mermaid
flowchart TD
    PROD["aion-products"] --> CORE["aion-core"]
    PROD --> DATA["aion-data"]
    RUNTIME["aion-runtime"] --> CORE
    RUNTIME --> DATA
    DATA -- "implements ports" --> CORE
    CORE -. runs on .-> INFRA["aion-infra"]
    DATA -. runs on .-> INFRA
    RUNTIME -. runs on .-> INFRA
    PROD -. runs on .-> INFRA
    INFRA -. deploys image .-> RUNTIME
    DOCS["aion-docs"] -. governs (no code dep) .-> PROD & CORE & DATA & RUNTIME & INFRA
```

| From ↓ / May depend on → | docs | core | data | runtime | infra | products |
|---|---|---|---|---|---|---|
| **aion-docs** | — | no | no | no | no | no |
| **aion-core** | governed by | — | **no** | no | runtime only | **no** |
| **aion-data** | governed by | **yes** (contracts + ports) | — | no | runtime only | **no** |
| **aion-runtime** | governed by | **yes** | **yes** | — | runtime only | **no** |
| **aion-infra** | governed by | no | no | image only | — | no |
| **aion-products** | governed by | **yes** | **yes** | no | runtime only | — |

"Runtime only" means the code runs *on* infrastructure but does not import infra
as a code dependency. "Image only" means `aion-infra` builds and deploys
`aion-runtime`'s container image; it does **not** import runtime code — so no
cycle is created (see [ADR-002](../adr/ADR-002-runtime-host-ownership.md)).

> **Correction (2026-09-26 integration audit):** earlier revisions drew
> `core → data`. The implemented, intended direction is `data → core`: `@aion/core`
> has no database dependency and defines ports (`RunRepository`,
> `EventSink`, `ApprovalStore`, …); `@aion/data` builds against the real
> `@aion/core` and implements those ports in Postgres.

### One contract surface (pin lock)

`@aion/core` and `@aion/data` are not published to a registry; consumers
vendor them at pinned commits. **Every consumer must pin the same core commit**
(and runtime the matching data commit), or the system silently runs several
diverged contract surfaces. The current lock is recorded in
[`../releases/platform-contract-lock.json`](../releases/platform-contract-lock.json);
bump it and all pins together, as one reviewed change, and only to commits
reachable from a branch (never a dangling SHA).

## Bounded components (ADR-021)

The canonical source dependency matrix above is unchanged. Operational flow does not imply an import dependency.

| Component | Allowed boundary | Never authority for |
|---|---|---|
| Agent OS | Runtime-injected, versioned Core harness port (ADR-011), with scoped authenticated resource admission to Compute | Core policy/approval, canonical schema, dispatch outside Runtime |
| Compute | Scoped resource eligibility, admission/lease and local veto; sanitized evidence through the adapter | Business authorization or agent task planning |
| Sentinel | Trusted verification at Runtime, using the existing reviewed pinned verifier interface | Core grants, canonical bindings or new ingress |
| Action Engine | Authenticated Runtime HTTP, local queue and ADR-009 typed Decision Plane | Governed side effects, independent approvals or canonical outcomes |
| Products | Existing permitted build-time Core/Data contract dependencies and product-local storage; authenticated Runtime API for governed actions | Direct provider mutations, canonical SQL bypass, parallel policy |

No satellite imports Core/Data as a parallel control plane. Core never imports a concrete satellite or performs direct network calls to it; Runtime supplies the adapter. Data owns canonical external references and inert intake receipts, including durable linkage to canonical execution; local queue/checkpoint/lease journals remain subordinate. Infra consumes immutable built artifacts only. Protected data remains in the approved sovereign boundary; ADR-012/016/017/018 apply. ADR-004 and ADR-020 still define their own satellite ownership.

**Pin lock reconciliation remains open:** the recorded historical proposed lock does not reflect all currently consumed pins. Preserve the currently consumed Continuous Assurance contract; reconcile Core lineage and Data migration 0016 before 0017–0019, then review exact matching consumer pins as one release set. No adoption of a new default pin or activation by this document; see the [implementation register](../roadmap/sovereign-platform-implementation-register.md).

## Hard rules

1. **Dependencies flow downward, never upward.** Products and runtime depend on
   core and data. **Data depends on core's contracts and persistence ports and
   implements them (ports & adapters); core never imports data** — core stays
   vendor- and database-agnostic, and the runtime composition root injects
   data's adapters into core. **Nothing depends on products.**
2. **No cycles.** If two repositories need each other, a boundary is wrong —
   resolve it with an ADR, don't add a back-edge.
3. **aion-docs has no code dependencies and is not depended on in code.** It
   governs; it is not imported.
4. **No repository invents a canonical entity owned by another.** Canonical
   business entities live once, in `aion-data`.
5. **Products reach the platform through contracts, never around it.** No
   product bypasses the control plane to perform a governed action, and none
   forks a canonical schema.
6. **Legacy is never a dependency.** No repository imports, vendors, or depends
   on Aion-Sys. See [../legacy/README.md](../legacy/README.md).
7. **The runtime host composes; it does not redefine.** `aion-runtime` wires
   Core + Data into a running service and owns the deployable image. It must not
   hold orchestration policy, canonical schema, provider SDKs, or product logic.
   `aion-infra` consumes its **image**, never its code. See
   [ADR-002](../adr/ADR-002-runtime-host-ownership.md).

## Where does it belong? — decision aid

| If the thing is… | It belongs in… |
|---|---|
| architecture, a standard, an ADR, a template, terminology | **aion-docs** |
| a decision about *what happens / who does it / whether it's allowed* | **aion-core** |
| the canonical shape, storage, or lineage of a business entity | **aion-data** |
| where/how something runs, an environment, a secret store, CI/CD | **aion-infra** |
| the process that *boots and hosts* the platform (composition root, health, migration entrypoint, the deployable image) | **aion-runtime** |
| a customer or internal product screen/flow/experiment | **aion-products** |
| a capability reused across products and worth standardizing | **aion-core**, only under the [platformization rule](../roadmap/platform-maturity.md#platformization-rule) |

## Enforcing this

- New code that violates the direction table is a **drift defect**, addressed
  before merge.
- A capability that "sort of fits two repos" is a signal to clarify ownership
  via [../governance/authority-model.md](../governance/authority-model.md), not
  to duplicate it.
- Cross-repo contracts (events, data, APIs) are defined to the standards in
  [../engineering/](../engineering/README.md) and, when architecturally
  significant, recorded as ADRs.
