# Architecture

This section is the load-bearing description of the AION system: what the
layers are, what each is responsible for, and where the seams between them run.
It defines architecture and contracts — not implementation.

## Documents

| Document | Purpose |
|---|---|
| [sovereign-intelligence-doctrine.md](sovereign-intelligence-doctrine.md) | **Binding** Sovereign Intelligence Doctrine (ADR-016): data/intelligence sovereignty, offline-first, IP exposure gate, vendor independence. |
| [sovereign-model-router.md](sovereign-model-router.md) | **ADR-017** — inference classes + local-first routing; no silent frontier fallback. |
| [restricted-external-gateway.md](restricted-external-gateway.md) | **ADR-018** — default-deny outbound IP policy on Runtime Execution Gateway. |
| [application-fabric/RFC-001-aion-application-fabric.md](application-fabric/RFC-001-aion-application-fabric.md) | **ADR-026 / RFC-001** — governed application interoperability, adapter contracts and AAF-M001 acceptance. |
| [application-fabric/AAF-177-repository-contract-inventory.md](application-fabric/AAF-177-repository-contract-inventory.md) | **AIO-177** — source-backed Core/Data/Runtime contract inventory, reuse map, gaps and implementation constraints. |
| [application-fabric/AAF-177-canonical-contract-crosswalk.md](application-fabric/AAF-177-canonical-contract-crosswalk.md) | **AIO-177** — field-level RFC-001 mapping, AIO-169/170 authorization reconciliation, minimal connection/manifest and artifact ownership decisions. |
| [application-fabric/AAF-security-owner-reconciliation-AIO-169-AIO-170.md](application-fabric/AAF-security-owner-reconciliation-AIO-169-AIO-170.md) | **AIO-169 / AIO-170 integration** — security-owner questions, claim/grant boundaries and Runtime composition; owner acceptance pending. |
| [application-fabric/AAF-M001-internal-draft-artifact-persistence-design.md](application-fabric/AAF-M001-internal-draft-artifact-persistence-design.md) | **AIO-183** — Data review proposal for tenant-scoped immutable draft artifacts and human-review lifecycle. |
| [system-overview.md](system-overview.md) | What AION is and is not; the layered model. |
| [execution-platform-v1.md](execution-platform-v1.md) | **Build contract:** Execution Plane, Grok→repos map, catalog, autonomy, 30-day backlog. |
| [system-context.md](system-context.md) | AION's boundary — external actors and systems. |
| [logical-architecture.md](logical-architecture.md) | The layers and how requests flow through them. |
| [control-plane.md](control-plane.md) | Orchestration, routing, policy, human gates. |
| [execution-layer.md](execution-layer.md) | Agents, workers, tools, external runtimes, humans. |
| [intelligence-layer.md](intelligence-layer.md) | Context, memory, reasoning, learning, evals. |
| [data-layer.md](data-layer.md) | Canonical data, events, memory, lessons, analytics. |
| [product-layer.md](product-layer.md) | How products consume the platform. |
| [product-module-contract.md](product-module-contract.md) | How a product module plugs into the Workspace and Runtime ([ADR-015](../adr/ADR-015-workspace-product-module-contract.md), Proposed). |
| [../roadmap/aion-build-map-creative-os.md](../roadmap/aion-build-map-creative-os.md) | Build map / Creative OS handoff: repos, flow, rules, gates, backlog. |
| [learning-loop.md](learning-loop.md) | Context → outcome → lesson → memory. |
| [observability.md](observability.md) | The traceability model for every action. |
| [security-model.md](security-model.md) | Identities, least privilege, controls. |
| [security-infrastructure-standard-v1.md](security-infrastructure-standard-v1.md) | **AIO-43 control baseline (v1.1)** — mandatory/recommended controls, audit map, agent registry fields, supply-chain/trust/web modules, AION gap list. |
| [agent-identity-registry.md](agent-identity-registry.md) | **AIO-44** Agent Identity Registry — SIS-AG-02 fields, API, enforcement. |
| [secure-execution-layer-v1.md](secure-execution-layer-v1.md) | **AIO-45** Secure Execution Layer contract + threat model (+ financial-action / supply-chain / evidence contract). |
| [agent-security-evidence-contract.md](agent-security-evidence-contract.md) | **2026-11-09** Consequential execution evidence chain + ASE-* predeployment tests. |
| [sentinel-runtime-data-trust-boundary-verification.md](sentinel-runtime-data-trust-boundary-verification.md) | **2026-11-09** Sentinel→Runtime→Data staging verification plan (AIO-121/122 gates). |
| [revenue-ledger-v1.md](revenue-ledger-v1.md) | **2026-11-10** Commercial ledger planes — invoices, collections, costs, client margin. |
| [continuous-assurance-v1.md](continuous-assurance-v1.md) | **AIO-47** Continuous Assurance check catalog, cadence, evidence, escalation. |
| [../governance/financial-action-policy.md](../governance/financial-action-policy.md) | Cross-vertical financial-action authorization loop (SIS-GX-11). |
| [../governance/business-action-risk-classification.md](../governance/business-action-risk-classification.md) | Authority-based business-action risk → Observe/Assist/Execute. |
| [environments.md](environments.md) | Environment isolation and promotion. |
| [system-integration-overview.md](system-integration-overview.md) | **As-built wiring** of layers → repos, audit findings, next steps to production (2026-09-26). |

## Reading order

Start with `sovereign-intelligence-doctrine.md` (binding posture), then
`system-overview.md`, then `logical-architecture.md`. The layer documents
(`control-plane`, `execution-layer`, `intelligence-layer`, `data-layer`,
`product-layer`) can then be read in any order. `learning-loop.md`,
`observability.md`, and `security-model.md` are cross-cutting and apply to
every layer.

## Non-goals of this section

- No vendor lock-in. When a technology is not chosen, the **required
  capability** is documented and the choice deferred to an ADR.
- No implementation detail that belongs in a code repository.
- No speculative subsystems. A layer being described here does not mean it is
  built now; see [../roadmap/build-order.md](../roadmap/build-order.md).
