# Sovereign ecosystem extension — proposed

Companion to [agent platform consolidation](agent-platform-consolidation.md). This index covers public architecture review proposals only; private applications maintain their own access-controlled integration reviews. It does not disclose private repository inventory, customer data or internal operational details.

## Public extension proposals

| Repository | Review | Proposed role |
|---|---|---|
| aion-core | [#39](https://github.com/Ceoloo/aion-core/pull/39) | canonical control plane and adapter ports |
| aion-products | [#47](https://github.com/Ceoloo/aion-products/pull/47) | product missions; revenue proof first |
| aion-desks | [#6](https://github.com/Ceoloo/aion-desks/pull/6) | commerce satellite, ADR-004 retained |
| aion-workspace | [#1](https://github.com/Ceoloo/aion-workspace/pull/1) | workspace boundary, ownership pending ADR |
| aion-forge | [#13](https://github.com/Ceoloo/aion-forge/pull/13) | governed development factory candidate |
| aion-security | [#2](https://github.com/Ceoloo/aion-security/pull/2) | security engineering/assurance candidate |
| AION-Wealth-OS | [#4](https://github.com/Ceoloo/AION-Wealth-OS/pull/4) | educational finance satellite |
| AION-Opportunity-Builder | [#1](https://github.com/Ceoloo/AION-Opportunity-Builder/pull/1) | provisional discovery product |
| AION-Launchpad- | [#1](https://github.com/Ceoloo/AION-Launchpad-/pull/1) | provisional launch planning product |
| aion-growth-funnel | [#1](https://github.com/Ceoloo/aion-growth-funnel/pull/1) | provisional acquisition satellite |

## Consolidation decisions (not yet ratified)

- One canonical Core / Data / Runtime authority; all applications are clients or bounded adapters.
- One operator experience contract; competing workspace shells must be resolved by ADR before source migration.
- Shared media production engine and approved knowledge interfaces, not parallel upload/render pipelines; product-specific UX may remain separate.
- Model evaluation and selection are independent from hardware admission and agent lifecycle.
- Security engineering defines and verifies controls, Sentinel verifies identity, Core authorizes, Infra deploys controls.
- Experimental applications with missing documentation require mission and source inventory before retain/merge/archive decisions. Legacy placeholders remain untouched.
- Private applications have access-controlled reviews; never move private material into public code, documentation or inference.

## Merge / implementation order

Ratify master and dependency boundaries first. Preserve existing revenue proof and contract pins. Build deterministic Agent OS adapter and local Compute proof next. Then add authenticated product and workspace clients in shadow/read-only mode. Verify Sentinel, staging and recovery before activating governed mutations. Product-specific pilots require measurable outcomes and their own review. No cross-repo merge, deployment or production migration is authorized by this index.

Every review is documentation-only; CI and integration evidence must be obtained before implementation acceptance.
