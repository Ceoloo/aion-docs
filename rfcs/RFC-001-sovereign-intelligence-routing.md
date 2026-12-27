# RFC-001 — Sovereign Intelligence Routing

Status: Proposed | Linear: AIO-150

## Decision
AION owns the intelligence control plane: model selection, tenant policy, confidentiality, budgets and routing provenance. OpenRouter is an optional cloud inference adapter, not the control plane. Applications use a centralized AION Intelligence Gateway. Prefer local/private inference when capable and policy compliant; external inference requires authorization. Never silently downgrade confidentiality on fallback.

## Boundaries
- AION Core owns vendor-neutral contracts and policy decisions; it does not own persistence or provider SDKs.
- Sentinel: identity and authorization. Runtime: sole state-changing execution gateway. Data: durable routing decisions and operational truth.
- Gateway: model invocation only, no independent action authority. Adapters: local inference, private cloud, OpenRouter and direct approved providers.
- Existing core capability routing is not proof of model routing. Audit before implementing.

## Contract
Input: tenant, actor, task, capability, sensitivity, permitted context, budget, deadline. Output: decision ID, policy version, selected model/adapter, rationale, cost ceiling, trace ID. Fail closed if policy cannot be evaluated. Do not persist prompts or secrets by default.

## Roadmap / release gates
1. P0 inventory direct provider calls, map AIO-45 secure execution dependencies. Gate: callers and routes identified.
2. P1 define gateway interface, registry and local/OpenRouter adapters. Gate: policy-enforced routing, no bypass, trace evidence.
3. P2 tenant isolation, Sentinel authorization, budgets, fallback constraints and audit. Gate: cross-tenant, leakage and fallback adversarial tests pass.
4. P3 quality/cost evaluation, compute scheduling and optional direct providers. Gate: benchmark evidence and operational approval.

## Non-goals
Rebuild OpenRouter marketplace, deploy infrastructure, enable production workloads, or bypass Runtime. Adapter choices are provisional. See AIO-150 for implementation tracking.
