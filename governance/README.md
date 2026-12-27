# Governance

Governance defines **who is allowed to do what, under which controls, and when a
human must decide.** AION is a governed system, not an autonomous one: humans
retain ultimate authority, agents operate under permissions, and important
actions can require human gates.

## Documents

| Document | Purpose |
|---|---|
| [authority-model.md](authority-model.md) | Where authority and ownership sit. |
| [human-gates.md](human-gates.md) | When a human must approve. |
| [agent-governance.md](agent-governance.md) | Agents as governed workers. |
| [agent-identity-registry-inventory.md](agent-identity-registry-inventory.md) | **AIO-44** production agent inventory (SIS-AG-02 / SIS-AG-10). |
| [permissions.md](permissions.md) | The permission model. |
| [action-tiers.md](action-tiers.md) | Observe / Assist / Execute product tiers (maps to L0–L4). |
| [agent-trust-score.md](agent-trust-score.md) | Per-execution Trust Score (five dimensions). |
| [risk-levels.md](risk-levels.md) | How actions are classified by risk. |
| [business-action-risk-classification.md](business-action-risk-classification.md) | **2026-11-09** Business-action authority → Observe/Assist/Execute. |
| [financial-action-policy.md](financial-action-policy.md) | Cross-vertical money/financing authorization loop. |
| [siaf/framework-v0.1.md](siaf/framework-v0.1.md) | **AIO-103** Sovereign Intelligence Assurance Framework v0.1 (Proposed): twelve controls, hard stops, [catalogue](siaf/controls.yaml) and [crosswalk](siaf/standards-crosswalk.md). |
| [siaf/workload-sovereignty-contract.md](siaf/workload-sovereignty-contract.md) | **AIO-104** Workload postures, classification table and evidence metadata (Proposed). |
| [change-management.md](change-management.md) | How changes reach production. |
| [portfolio-registry.md](portfolio-registry.md) | **AIO-88** Holding portfolio registry (GROW/VALIDATE/INCUBATE/PAUSE). |
| [investment-committee.md](investment-committee.md) | **AIO-88** Investment Committee admission and funding process. |
| [../strategy/aion-universe-ecosystem-charter.md](../strategy/aion-universe-ecosystem-charter.md) | AION Universe ecosystem charter (executive direction). |
| [../architecture/security-infrastructure-standard-v1.md](../architecture/security-infrastructure-standard-v1.md) | AIO-43 TechOps control baseline (mandatory agent registry fields). |
| [../architecture/agent-identity-registry.md](../architecture/agent-identity-registry.md) | AIO-44 Agent Identity Registry contract. |

## The governance stance

- **Humans retain ultimate authority.** Financial, destructive, strategic, and
  high-risk actions are theirs to approve.
- **Least privilege by default.** Every identity gets only what its work needs.
- **Explicit ownership.** One canonical owner per entity, workflow, agent,
  metric, and permission.
- **Sovereign intelligence.** Protected data, models, and execution stay inside
  AION’s controlled boundary; external participation is optional and
  policy-gated.
  ([doctrine](../architecture/sovereign-intelligence-doctrine.md),
  [ADR-016](../adr/ADR-016-sovereign-intelligence-doctrine.md))
- **Observability underwrites governance.** You cannot govern what you cannot
  see. See [../architecture/observability.md](../architecture/observability.md).
- **Autonomy is earned per workflow, within policy** — never assumed. See
  [../roadmap/platform-maturity.md](../roadmap/platform-maturity.md).
