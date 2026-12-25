# Sovereign ecosystem extension — proposed

Companion to [agent platform consolidation](agent-platform-consolidation.md) and [ADR-021](../adr/ADR-021-sovereign-agent-platform-boundaries.md). The approved boundary direction does not ratify the individual proposals indexed here. This index covers public architecture review proposals only; private applications maintain their own access-controlled integration reviews. It does not disclose private repository inventory, customer data or internal operational details.

## Public extension proposals

| Repository | Review | Proposed role |
|---|---|---|
| aion-core | [#39](https://github.com/Ceoloo/aion-core/pull/39) | canonical control plane and adapter ports |
| aion-products | [#47](https://github.com/Ceoloo/aion-products/pull/47) | product missions; revenue proof first |
| aion-desks | [#6](https://github.com/Ceoloo/aion-desks/pull/6) | existing accepted commerce satellite (ADR-004); incremental proposal separate |
| aion-workspace | [#1](https://github.com/Ceoloo/aion-workspace/pull/1) | workspace boundary, ownership pending ADR |
| aion-forge | [#13](https://github.com/Ceoloo/aion-forge/pull/13) | governed development factory candidate |
| aion-security | [#2](https://github.com/Ceoloo/aion-security/pull/2) | accepted permanent TechOps satellite (ADR-020); incremental candidate separate |
| AION-Wealth-OS | [#4](https://github.com/Ceoloo/AION-Wealth-OS/pull/4) | educational finance satellite |
| AION-Opportunity-Builder | [#1](https://github.com/Ceoloo/AION-Opportunity-Builder/pull/1) | provisional discovery product |
| AION-Launchpad- | [#1](https://github.com/Ceoloo/AION-Launchpad-/pull/1) | provisional launch planning product |
| aion-growth-funnel | [#1](https://github.com/Ceoloo/aion-growth-funnel/pull/1) | provisional acquisition satellite |

## Boundaries and proposed follow-up decisions

ADR-021 accepts one canonical Core / Data / Runtime authority and bounded components; ADR-009, ADR-011 and ADR-020 remain in effect. The following product, workspace, media, model-selection and repository inventory decisions are not individually ratified by that approval.

- Accepted boundary: one canonical Core / Data / Runtime authority; all applications are clients or bounded adapters.
- One operator experience contract; competing workspace shells must be resolved by ADR before source migration.
- Shared media production engine and approved knowledge interfaces, not parallel upload/render pipelines; product-specific UX may remain separate.
- Model evaluation and selection are independent from hardware admission and agent lifecycle.
- Accepted boundary: TechOps security engineering defines/tests controls under ADR-020, Sentinel verifies identity, Core authorizes, Infra deploys controls.
- Experimental applications with missing documentation require mission and source inventory before retain/merge/archive decisions. Legacy placeholders remain untouched.
- Private applications have access-controlled reviews; never move private material into public code, documentation or inference.

## Merge / implementation order

Master ownership boundaries are accepted; review remaining dependency/pin-lock and migration gates first. Preserve existing revenue proof and contract pins. Build deterministic Agent OS adapter and local Compute proof next. Then add authenticated product and workspace clients in shadow/read-only mode. Verify Sentinel, staging and recovery before activating governed mutations. Product-specific pilots require measurable outcomes and their own review. No cross-repo merge, deployment or production migration is authorized by this index.

Some linked reviews now contain isolated implementation candidates; their exact-head evidence and remaining gates are recorded in the [implementation register](../roadmap/sovereign-platform-implementation-register.md). None becomes release-approved by this index.
