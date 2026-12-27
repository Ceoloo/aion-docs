# Architecture Decision Records (ADRs)

An ADR captures a significant architectural decision: the context, the decision,
the alternatives considered, and the consequences. ADRs are how AION makes its
reasoning **durable and reviewable** — so future engineers (and agents)
understand not just *what* was decided but *why*.

## When to write an ADR

Write an ADR when a decision:

- alters a **repository boundary** or **ownership**;
- changes a **cross-repo contract** (event, data, or API);
- **selects or replaces a technology/vendor** previously left open;
- changes a **governance rule** (permission model, gate policy, risk mapping);
- sets a **precedent** future work will follow.

**Do not** write an ADR for routine, reversible, in-boundary changes. ADR noise
is as harmful as no ADRs. See
[../governance/change-management.md](../governance/change-management.md).

> Guidance: **Do not create unnecessary ADRs yet.** Prefer extending existing
> decisions; only add an ADR when a boundary or precedent actually changes.

## The standard

Every ADR follows the structure in
[ADR-000-template.md](ADR-000-template.md):

```
# ADR-XXX: Title
Status:
Date:
Decision Owners:
## Context
## Decision
## Alternatives Considered
## Consequences
### Positive
### Negative
## Implementation Notes
## Follow-up Decisions
```

## Status values

- **Proposed** — under discussion.
- **Accepted** — decided and in force.
- **Superseded by ADR-YYY** — replaced by a later decision (never deleted).
- **Deprecated** — no longer applicable.

ADRs are **append-only history**: a wrong decision is superseded by a new ADR,
not edited away.

## The capability-over-vendor rule

When a technology is not yet chosen, **do not lock a vendor in an ADR
prematurely.** Record the required capability and defer:

> Bad: *"AION must use Kafka."*
> Better: *"AION requires durable asynchronous event delivery once
> throughput/reliability requirements justify a broker. The implementation will
> be selected through an ADR."*

## Index

| ADR | Title | Status |
|---|---|---|
| [ADR-000](ADR-000-template.md) | Template | Template |
| [ADR-001](ADR-001-greenfield-reset.md) | Greenfield Reset | Accepted |
| [ADR-002](ADR-002-runtime-host-ownership.md) | Runtime Host Ownership | Accepted |
| [ADR-003](ADR-003-execution-gateway-into-runtime.md) | Reconcile Execution Gateway into Runtime | Accepted |
| [ADR-004](ADR-004-aion-desks-repo-ownership.md) | `aion-desks` Repository Ownership | Accepted |
| [ADR-005](ADR-005-runtime-identity-plane.md) | Runtime Identity Plane (Authn → Authz) | Accepted |
| [ADR-006](ADR-006-agent-trust-score.md) | Agent Trust Score (Execution Contract) | Accepted |
| [ADR-007](ADR-007-observe-assist-execute-tiers.md) | Observe / Assist / Execute Action Tiers | Accepted |
| [ADR-008](ADR-008-authority-and-provenance-primitives.md) | Authority and Provenance Primitives | Accepted |
| [ADR-009](ADR-009-decision-plane.md) | Decision Plane (System-One Judgments) | Accepted |
| [ADR-010](ADR-010-posthog-analytics-plane.md) | Adopt PostHog as the Analytics / Experimentation Plane | Accepted |
| [ADR-011](ADR-011-harness-execution-seam.md) | Adopt UHP / HarnessRouter as the Harness-Execution Seam | Accepted |
| [ADR-012](ADR-012-secure-execution-layer-v1.md) | Secure Execution Layer v1 (AIO-45) | Accepted |
| [ADR-013](ADR-013-command-center-configuration-authority.md) | Command Center Configuration Authority and Staged Workforce Administration | Proposed |
| [ADR-014](ADR-014-outcome-based-systems-engineering.md) | Outcome-Based Systems Engineering as operating philosophy | Accepted |
| [ADR-015](ADR-015-workspace-product-module-contract.md) | Workspace Product Module Contract; Creative OS as the First Module | Proposed (built-in apps amendment Accepted) |
| [ADR-016](ADR-016-sovereign-intelligence-doctrine.md) | Sovereign Intelligence Doctrine | Accepted |
| [ADR-017](ADR-017-sovereign-model-router.md) | Sovereign Model Router | Accepted |
| [ADR-018](ADR-018-restricted-external-gateway.md) | Restricted External Gateway (IP Policy) | Accepted |
| [ADR-019](ADR-019-crm-soe-ownership-path.md) | CRM System-of-Engagement Ownership Path (Twenty primary SoE) | Superseded in part by ADR-026 |
| [ADR-020](ADR-020-aion-security-repo-ownership.md) | `aion-security` Repository Ownership | Accepted |
| [ADR-021](ADR-021-sovereign-agent-platform-boundaries.md) | Sovereign Agent Platform — Bounded Execution Components | Accepted (ownership / boundaries only) |
| [ADR-022](ADR-022-solo-founder-governance.md) | Solo Founder Governance — isolated synthetic staging only | Accepted (policy only; no run authorization) |
| [ADR-023](ADR-023-one-off-solo-staging-cost-target.md) | One-off isolated synthetic staging cost-target exception | Accepted (design only; no paid creation or run authorization) |
| [ADR-024](ADR-024-platform-capability-interoperability.md) | Platform-wide Capability Interoperability and Replaceability | Accepted (architecture principle only; no activation or release authorization) |
| [ADR-025](ADR-025-persistent-cloud-foundation.md) | Persistent Cloud Foundation and Infrastructure Lifecycle Governance | Accepted (governance framework only; no operational activation, spend or provisioning) |
| [ADR-026](ADR-026-aion-owned-crm-records.md) | AION Owns Its CRM Records; External CRMs Are Optional Connectors | Accepted (ownership only; no cutover, activation or release authorization) |

