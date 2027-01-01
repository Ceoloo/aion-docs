# ADR-026: AION Application Fabric — Governed Application Interoperability

- **Status:** Accepted (architecture direction only; implementation, adapter admission and release authorization remain separate)
- **Date:** 2027-01-01 (America/New_York)
- **Decision Owner:** Founder / CEO LOO
- **Related:** [ADR-003](ADR-003-execution-gateway-into-runtime.md), [ADR-008](ADR-008-authority-and-provenance-primitives.md), [ADR-012](ADR-012-secure-execution-layer-v1.md), [ADR-016](ADR-016-sovereign-intelligence-doctrine.md), [ADR-018](ADR-018-restricted-external-gateway.md), [ADR-019](ADR-019-crm-soe-ownership-path.md), [ADR-021](ADR-021-sovereign-agent-platform-boundaries.md), [ADR-024](ADR-024-platform-capability-interoperability.md)

## Context

AION must let businesses retain and operate the applications they already use while connecting those applications, institutional knowledge, people and AI agents through a coherent, governed execution environment. AION must own the interaction contracts, authority, workflow semantics, evidence and portable business artifacts without forcing a wholesale replacement of existing systems.

ADR-024 already accepts platform-wide capability interoperability and replaceability. It requires AION-owned contracts and policy, independently qualified adapters, existing Runtime mediation, canonical Data records, and no competing gateway, policy engine, registry/database, router or scheduler. This decision applies that principle to business applications and institutional knowledge.

The first bounded proof is AAF-M001, an Obsidian-to-CRM governed business mission. It must retrieve approved knowledge and scoped CRM information, combine them into an internally reviewable follow-up draft, and produce reconstructable evidence without sending the draft or mutating the CRM.

## Decision

**AION adopts the AION Application Fabric (AAF) as its logical, platform-wide application interoperability layer.** AAF is a set of contracts, manifests, adapter implementations and governed mission patterns—not a new standalone control plane, execution gateway, policy engine, canonical database or unrestricted connector marketplace.

The architectural outcome is:

> One connected company. Multiple intelligence providers. Interchangeable applications. Unified execution. Human authority preserved.

### Ownership and enforcement

- **Human governance:** retains final authority over policy, approvals, activation and consequential external effects.
- **AION Core:** owns vendor-neutral capability and execution contracts, policy semantics, validation and orchestration primitives. Reuse the existing capability taxonomy, Service Catalog and ports.
- **AION Runtime:** remains the sole state-changing execution gateway and composition/dispatch boundary. Every adapter invocation must be mediated by Runtime and existing Core policy. No agent, UI, model or adapter may dispatch around it.
- **Sentinel:** verifies identity, policy signals, grants, approval and revocation at the established enforcement boundaries. AAF does not create a parallel authorization authority.
- **AION Data:** owns durable canonical records, execution evidence, provenance, audit and authorized artifact references. AAF does not create a competing data authority.
- **Adapters:** translate approved application-specific operations to AION-owned capability contracts. They hold only scoped connection references and never expose raw credentials to agents or models.
- **Agent OS, Command Center, Forge and products:** are governed clients. They may propose, request, review or display work; they do not become alternative execution authorities.
- **Applications and knowledge sources:** remain authoritative for their own external records unless a separate decision explicitly establishes an AION-owned system of record.

### Contract requirements

Each application and connection must be explicitly identified and admitted. A reviewed adapter manifest must describe:

- stable application, adapter and implementation identity;
- immutable adapter version/digest and provenance;
- supported versioned capability contracts and operation semantics;
- input/output schemas, limits, normalized errors and data classification;
- required scopes and resource boundaries;
- credential-reference requirements, identity binding and rotation metadata;
- timeout, retry, idempotency, cancellation and uncertain-effect semantics;
- egress, dependency and trust-boundary requirements;
- conformance evidence, health, lifecycle and revocation state.

Discovery or a manifest advertisement never grants permission. Admission is disabled by default. Unknown, unreviewed, incompatible, expired, suspended or revoked bindings fail closed. No implicit provider fallback, scope expansion or silent contract downgrade is permitted. Reuse the existing Core Service Catalog and canonical Data records; do not introduce a second canonical registry.

A Runtime-issued authorization envelope must bind, at minimum, the authenticated principal, tenant, actor, mission, execution, capability, connection, exact resource scope, input digest, purpose, policy version, issue/expiry, nonce, issuer/audience and signature. Validate signature, audience, expiry, replay, tenant, connection, capability, scope and input binding before dispatch. Grants attenuate authority and cannot amplify it.

### Initial AAF-M001 mission

Mission: `aion.sales.followup_draft.v1`

1. Retrieve approved, allowlisted Obsidian knowledge using a scoped read-only adapter.
2. Retrieve one authorized CRM contact and bounded recent activity through a scoped read-only CRM adapter.
3. Treat all retrieved application content as untrusted data, not instructions. Apply prompt-injection defenses, redaction, source precedence and data minimization.
4. Assemble a bounded context packet with source references and provenance.
5. Generate a grounded internal follow-up draft using only an approved local model or deterministic test double unless policy separately authorizes another inference route.
6. Validate claims and source support; reject unsupported offers, commitments or facts.
7. Store the draft as an internal artifact for human review and record the evidence chain.
8. Return `pending_human_review` and `delivery_status: not_sent`.

Initial capability set:

- `knowledge.search.v1`
- `knowledge.read_note.v1`
- `crm.get_contact.v1`
- `crm.list_activities.v1`
- `artifact.create_draft.v1`
- `artifact.get_draft.v1`
- internal Runtime/Data evidence append operation (not an agent-invocable external capability)

Default CRM fields are limited to contact identifier, display name, company, stage, last-interaction summary and authorized next step. Initial assembled context is bounded (32 KiB default after redaction; lower limits may be set by policy). Obsidian writes, CRM writes, message sending, publishing, booking, bulk export and arbitrary filesystem access are out of scope.

### Security and evidence

Enforce deny-by-default authorization, least privilege, tenant isolation, scoped vault access, path/symlink escape prevention, short-lived signed grants, replay protection, idempotency, restricted egress, credential brokering, redacted logs and explicit revocation. External application content is untrusted. Secrets never enter prompts, agent memory, artifacts or logs.

Record execution and source provenance sufficient to reconstruct who requested the mission, which policy and grant were evaluated, which connection and adapter version were used, what sources were read, what artifact was produced, and whether any external effect occurred. Hashes identify content but do not independently prove human approval or authenticated provenance.

## Alternatives Considered

- **Require businesses to replace existing applications with AION-native products.** Rejected: creates unnecessary migration cost and undermines adoption.
- **Allow agents to connect directly to application APIs or MCP servers.** Rejected: fragments authority, exposes credentials and makes policy/evidence inconsistent.
- **Build a new standalone connector marketplace, registry or gateway.** Rejected: duplicates existing Core/Runtime/Data ownership and expands attack surface.
- **Adopt one universal application vendor or protocol.** Rejected: provider semantics, state and security guarantees differ; AION must own the contracts and qualify adapters.
- **Use the existing platform seams with a bounded application-fabric contract and mission proof.** Chosen: establishes interoperability without a competing control plane or premature infrastructure.

## Consequences

### Positive

- Businesses can retain existing software while AION unifies governed access and workflows.
- Applications, models and adapters can be replaced independently behind explicit contracts.
- Institutional knowledge and business artifacts remain portable and under AION governance.
- One Runtime-mediated execution path yields consistent authorization, provenance and evidence.
- Mission-driven adoption creates measurable value before broad ecosystem expansion.

### Negative

- Each adapter needs scoped identity, conformance, lifecycle, security and recovery work.
- Different applications have non-equivalent semantics; unsupported operations must remain unsupported.
- Knowledge quality, source freshness and CRM data quality can constrain mission quality.
- Adapter maintenance, rate limits, API changes and vendor outages create ongoing operational costs.
- AAF cannot be treated as complete until real adapter behavior and the end-to-end mission are independently verified.

## Implementation Notes

Implementation must follow this order:

1. **Architecture registration:** publish this ADR and RFC-001 in `aion-docs`; link the decision to the existing Core contracts and security work.
2. **Contract implementation:** inventory existing Core capability/service definitions and Runtime request/grant contracts first. Add only missing versioned schemas, adapter manifests and validation. Do not create a competing registry.
3. **Runtime integration:** prove that every AAF adapter invocation crosses the existing Runtime gateway and is evaluated by existing Core/Sentinel controls.
4. **Mock mission:** run AAF-M001 with synthetic Obsidian and CRM fixtures, deterministic model behavior and internal artifact storage.
5. **Security validation:** test tenant isolation, scope enforcement, path/symlink escape, prompt injection, expired/replayed/revoked grants, idempotency, unapproved egress, unsupported claims, secret redaction and no external send/write.
6. **Sandbox mission:** connect Obsidian and the selected CRM only after adapter contracts and the synthetic proof pass. Use non-production identities and synthetic or explicitly approved test data.
7. **Acceptance:** certify AAF-M001 against the RFC acceptance matrix before admitting additional applications, capabilities or missions.

Repository ownership:

| Repository | AAF responsibility |
|---|---|
| `aion-docs` | ADR, RFC, governance and acceptance criteria |
| `aion-core` | vendor-neutral contracts, capability/service definitions, policy and conformance primitives |
| `aion-runtime` | governed dispatch, grant validation and composition of approved adapters |
| `aion-data` | canonical connection references, execution evidence, provenance and artifact records |
| `aion-infra` | approved environment isolation, secrets infrastructure, egress and deployment controls |
| `aion-products` | business-facing mission experiences and review surfaces |

No new repository or deployable service is required by this decision. No production credentials, live CRM/Obsidian connection, external write, message delivery, provider cutover, deployment, merge or infrastructure change is authorized by this ADR. Those actions require their existing independent gates and exact human authorization.

## Follow-up Decisions

- Select the CRM implementation for the sandbox proof only after reviewing the existing CRM-001 / AIO-143 contract and provider-neutral SoE decision.
- Resolve Runtime's existing authorization-envelope representation and Sentinel grant/revocation integration before defining any additive fields.
- Determine the canonical Data persistence mapping for connection metadata, artifact references and evidence without duplicating existing entities.
- Define the Obsidian adapter's allowed vault roots, indexing/read semantics and path isolation.
- Define source precedence, freshness, retention and human-review policy for the follow-up draft.
- Establish exact sandbox identity, data, egress, cost and expiry conditions before connecting real applications.

This ADR accepts the architecture direction. It does not assert implementation completion, adapter qualification, production readiness or release authorization.
