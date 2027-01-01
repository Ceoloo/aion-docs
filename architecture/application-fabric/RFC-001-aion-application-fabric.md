# RFC-001: AION Application Fabric

- **Version:** 0.2.0
- **Status:** Accepted architecture direction; implementation contract for review
- **Date:** 2027-01-01 (America/New_York)
- **Decision:** [ADR-026 — AION Application Fabric](../../adr/ADR-026-aion-application-fabric.md)
- **Program:** AAF-M001 — Obsidian-to-CRM Governed Business Mission

## 1. Purpose

AION Application Fabric (AAF) makes existing business applications, institutional knowledge, people and AI agents interoperable inside one governed business environment. AAF is a logical contract-and-adapter layer, not a new service or control plane.

**AION owns the contracts, authority, workflows, evidence and portable business artifacts. Applications remain replaceable implementations behind approved adapters.**

This RFC defines the minimum contract surface and first mission proof. It must be reconciled with existing Core, Runtime, Data and Sentinel contracts before implementation; it does not supersede them.

## 2. Non-negotiable architecture

- Human governance retains final authority.
- Runtime is the sole state-changing execution gateway.
- Core owns vendor-neutral capabilities, policy semantics and execution contracts.
- Sentinel verifies identity, policy, grants, approval and revocation at existing boundaries.
- Data owns canonical durable records, provenance, evidence and audit.
- Adapters translate; they do not authorize.
- Agents and models are untrusted proposers and cannot access application credentials directly.
- Application content is untrusted data, never policy or instructions.
- No second gateway, policy engine, canonical registry/database, router or scheduler.
- No unapproved public inference or egress for proprietary content.
- No external writes or sends in AAF-M001.

## 3. Trust zones

| Zone | Component | Trust posture |
|---|---|---|
| Z0 | Human governance | Authority and approval |
| Z1 | Agent/model reasoning | Untrusted; may propose only |
| Z2 | Runtime + Core + Sentinel enforcement | Trusted control and authorization boundary |
| Z3 | AAF contracts and adapter dispatch | Constrained translation under Runtime grant |
| Z4 | External applications and knowledge sources | External data; not trusted instructions |
| Z5 | Data, evidence and artifact storage | Canonical governed records |

Data flows from Z4 through a scoped Z3 adapter only after Z2 authorization. Z1 receives a minimized, redacted result. Any consequential action must return through Z2. Evidence is committed to Z5 through existing Data-owned interfaces.

## 4. Logical architecture

```mermaid
flowchart TD
  H[Human Governance] --> C[Core Contracts and Policy]
  A[Agent / Model: proposer only] --> R[Runtime Execution Gateway]
  C --> R
  S[Sentinel Identity, Grants and Revocation] --> R
  R --> F[AAF Contract + Adapter Dispatch]
  F --> O[Obsidian / Knowledge Adapter]
  F --> CRM[CRM Adapter]
  O --> EXT1[(Obsidian)]
  CRM --> EXT2[(CRM)]
  F --> D[AION Data Evidence and Artifact Records]
  D --> UI[Human Review Surface]
  UI --> H
```

AAF adapter dispatch is a Runtime-owned composition concern. It is not an independent ingress. Core's existing capability/service catalog remains the discovery and contract authority. Data remains the canonical persistence authority.

## 5. Contract model

The following are logical contract concepts. Before code is written, map each to existing canonical Core/Data/Runtime types and reuse those types where equivalent.

### 5.1 Application definition

- `application_id`: stable AION identifier
- `display_name`
- `application_class`: knowledge, CRM, communication, finance, project, storage, etc.
- `owner_boundary`: external application authority and AION adapter owner
- `supported_capabilities[]`
- `lifecycle_state`: proposed, qualified, active, degraded, suspended, revoked
- `data_classification`
- `policy_profile_ref`

### 5.2 Connection reference

- `connection_id`, `tenant_id`, `application_id`
- `external_account_ref`: opaque provider reference, never a credential
- `identity_binding_ref`, `credential_ref`, `rotation_version`
- `granted_scopes[]`, `resource_scope`
- `lifecycle_state`, `validated_at`, `expires_at`, `revoked_at`

Connection lifecycle is proposed as `pending_validation → active → degraded → suspended → revoked`. The canonical representation must be reconciled with existing Data and Sentinel lifecycle types.

### 5.3 Adapter manifest

- stable adapter identity and owner
- immutable version and artifact digest/provenance
- supported capability contract versions
- input/output schema references and semantic limits
- required scopes and resource constraints
- data classifications, egress and trust-boundary declaration
- credential-reference and identity requirements
- timeout, retry, idempotency, cancellation and uncertain-effect guarantees
- conformance evidence and health/expiry metadata

Manifests are descriptive, not authoritative. A manifest cannot grant permission, select a privileged substitute or override policy. Reuse existing Core Service Catalog and binding/admission surfaces.

### 5.4 Runtime authorization envelope

A Runtime-issued envelope binds:

- grant, execution, tenant, actor and mission identifiers
- capability and connection identifiers
- exact resource scope and purpose
- input digest and contract version
- policy version, issuer and audience
- issued/expiry times, nonce and signature

Validation must cover signature, issuer, audience, expiry, replay, tenant, connection, capability, scope, input digest, current effective grants and revocation. The final shape must reuse the existing Governed Action Envelope and Capability Grant contracts (AIO-169 / AIO-170) rather than introduce a competing grant format.

### 5.5 Artifact

The internal draft artifact includes:

- artifact identifier and tenant
- mission and execution identifiers
- content and content type
- source references and provenance
- model/adapter/contract versions
- validation findings
- status: `pending_human_review`
- delivery status: `not_sent`

Artifact persistence and audit use existing Data-owned contracts. No direct adapter write to canonical storage.

### 5.6 Audit/evidence

Record actor, tenant, mission, execution, capability, connection, adapter version/digest, policy version, grant reference, source references, input/output hashes, result, outcome, timestamp and any approval or denial reason. Redact secrets and unnecessary personal data. Evidence must support reconstruction without exposing credentials.

## 6. Initial capability contracts

| Capability | Effect | V1 behavior |
|---|---|---|
| `knowledge.search.v1` | external_read | scoped search over approved knowledge |
| `knowledge.read_note.v1` | external_read | read one allowlisted note |
| `crm.get_contact.v1` | external_read | read one authorized contact |
| `crm.list_activities.v1` | external_read | bounded recent activity |
| `artifact.create_draft.v1` | internal_write | create internal review artifact through Runtime/Data |
| `artifact.get_draft.v1` | internal_read | retrieve authorized internal artifact |
| evidence append | internal control | Runtime/Data only; never agent-invocable |

No external write, message send, publishing, booking, CRM mutation, Obsidian write, bulk export or arbitrary filesystem operation is included.

## 7. Mission AAF-M001

**Mission ID:** `aion.sales.followup_draft.v1`

**Outcome:** a source-grounded internal sales follow-up draft, available for human review, with a complete evidence trail and no external delivery.

### Execution flow

1. Human or authorized workflow submits the mission to Runtime with a bounded target and purpose.
2. Core validates request, actor, capability and policy; Sentinel verifies identity and current grants.
3. Runtime issues/validates a short-lived envelope for each adapter operation.
4. Obsidian adapter searches and reads only approved vault roots and notes.
5. CRM adapter reads only the requested contact and bounded recent activity.
6. Adapter outputs are schema-validated, size-limited, classified, redacted and tagged with provenance.
7. Agent/model receives minimized context. Retrieved content is explicitly untrusted and cannot alter policy, tools or scope.
8. Draft generation is grounded only in retrieved evidence. Unsupported claims, offers, commitments or personal details are rejected.
9. Runtime/Data persist the draft as an internal artifact and append execution evidence.
10. Human review surface presents the draft and provenance. Delivery remains not sent.

### Default bounds

- One contact per mission.
- Read-only access to CRM and Obsidian.
- 32 KiB maximum assembled context after redaction (policy may lower this).
- Bounded result count and activity window.
- No secrets in prompts, memory, logs or artifacts.
- Approved local model or deterministic test double unless a separately authorized inference policy permits another route.
- Idempotent artifact creation keyed to tenant + mission + execution/input identity.
- Same idempotency key with different input is a conflict; uncertain external effects are never blindly replayed.

## 8. Security requirements

1. Deny by default; least privilege; tenant and connection isolation.
2. Runtime is the only adapter dispatch gateway; verify there is no direct agent-to-app path.
3. Short-lived, signed, audience-bound and input-bound grants; replay defense and immediate revocation semantics.
4. No raw credentials in agent/model context; use a credential broker and opaque references.
5. Obsidian adapter uses an explicit vault-root allowlist; prevent traversal and symlink escape.
6. Treat CRM/Obsidian content as untrusted; defend against prompt injection and tool-manipulation attempts.
7. Enforce data classification, redaction, output size and restricted egress.
8. Audit decisions and outcomes with correlation; redact secrets and minimize personal data.
9. Validate schemas and semantic claims; do not fabricate missing data.
10. Preserve explicit unsupported, failed, denied and indeterminate outcomes; do not silently retry or substitute providers.

## 9. Required tests

- missing/invalid identity, tenant mismatch and cross-tenant resource access
- absent, overbroad, expired, replayed and revoked grants
- wrong issuer/audience, changed input digest and stale policy version
- connection suspension/revocation during execution
- vault traversal, symlink escape and access outside allowlisted roots
- prompt injection in notes and CRM activity
- oversized result, malformed schema, timeout and upstream outage
- duplicate idempotency and same key/different input conflict
- unsupported claims, fabricated offers and missing-source grounding failure
- unauthorized model egress and secret leakage in prompt/log/artifact
- direct adapter bypass and any non-Runtime dispatch attempt
- no CRM mutation, no Obsidian write and no outbound delivery
- evidence reconstruction from mission request through final artifact

## 10. Implementation sequence and repository ownership

1. **Registration:** aion-docs ADR-026 and RFC-001.
2. **Contracts:** inventory Core and Data definitions; add only missing types and schemas in `aion-core` / `aion-data`; no duplicate capability or grant systems.
3. **Runtime:** wire approved adapters through the existing gateway in `aion-runtime`; no new ingress.
4. **Synthetic proof:** mock adapters and mission fixture, deterministic model, tests and internal draft artifact.
5. **Security review:** negative-path and evidence tests; independent review before real application access.
6. **Sandbox:** scoped Obsidian and CRM adapters with synthetic/test data and non-production identity.
7. **Acceptance:** certify AAF-M001 against this RFC before broadening the catalog.

Implementation code must follow existing repository dependency rules. AAF does not create a new repository or deployable service. CRM selection is deferred to the existing CRM-001/AIO-143 contract review. Obsidian access mode and vault boundary are deferred to adapter design.

## 11. Acceptance matrix

AAF-M001 is accepted only when all conditions below have inspectable evidence:

- [ ] Canonical contracts validate and remain compatible with existing Core/Data/Runtime contracts.
- [ ] Every adapter operation is authorized and dispatched through Runtime.
- [ ] Synthetic mission completes end-to-end and produces exactly one internal draft artifact.
- [ ] Draft claims are grounded in source references; unsupported claims fail validation.
- [ ] Provenance and audit reconstruct actor, policy, grants, adapter versions, source reads and artifact.
- [ ] Cross-tenant, scope, replay, expiry, revocation and path-isolation tests pass.
- [ ] Prompt injection, secret leakage and unapproved egress tests pass.
- [ ] Duplicate/idempotency and uncertain-outcome tests pass.
- [ ] No external send, publish, CRM mutation or Obsidian write is possible in V1.
- [ ] Rollback, adapter suspension/revocation and evidence-retention procedures are documented.
- [ ] Independent technical/security review and exact sandbox authorization are recorded before live sandbox connection.

## 12. Explicit non-authorization

This RFC does not authorize production deployment, infrastructure provisioning, new credentials or IAM, live application connections, external writes/sends, data migration, CRM cutover, public model egress, release pin changes, merge, or expansion beyond AAF-M001. A passing test, accepted RFC, successful mock mission or adapter manifest is not production authority. Each later action remains subject to its existing human, security, environment and release gates.

## 13. Open decisions

- exact CRM adapter/provider under CRM-001 / AIO-143
- canonical Runtime authorization envelope and Sentinel revocation mapping
- Data-owned persistence mapping for connections, artifacts and evidence
- Obsidian read/index adapter and allowed vault roots
- source precedence, freshness and retention
- approved model route and context policy
- sandbox identity, data, egress, cost and expiry controls
