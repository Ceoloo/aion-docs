# ADR-024: Platform-wide Capability Interoperability and Replaceability

- **Status:** Accepted (architecture principle only; implementation and release authorization remain
  separate)
- **Date:** 2026-12-24 (America/New_York)
- **Decision Owner:** Founder / CEO LOO
- **Related:** [ADR-003](ADR-003-execution-gateway-into-runtime.md),
  [ADR-008](ADR-008-authority-and-provenance-primitives.md),
  [ADR-011](ADR-011-harness-execution-seam.md), [ADR-012](ADR-012-secure-execution-layer-v1.md),
  [ADR-015](ADR-015-workspace-product-module-contract.md) (proposed),
  [ADR-016](ADR-016-sovereign-intelligence-doctrine.md),
  [ADR-017](ADR-017-sovereign-model-router.md), [ADR-018](ADR-018-restricted-external-gateway.md),
  [ADR-019](ADR-019-crm-soe-ownership-path.md),
  [ADR-021](ADR-021-sovereign-agent-platform-boundaries.md)

## Context

The Founder directs that everything AION builds should be interchangeable and interoperable: new
harnesses, models and tools must be easy to introduce or replace without rewriting the system.
Existing decisions already establish provider-neutral execution, harness routing, model routing, CRM
backends, sovereignty and bounded component ownership. Their purpose is not to encode today's
vendors as AION's permanent design.

A shared API shape alone is not substitutability. Two providers may differ in semantics, state,
cancellation, identity, cost, capabilities, data exposure and effect guarantees. Changing a
component must not silently change what a workflow does, what it may access or what the ledger says
happened.

## Decision

**AION owns the contracts, policy, workflows, knowledge, execution history and outcomes.
Implementations are replaceable behind explicit compatible interfaces.**

This platform-wide principle applies to new and materially changed components: models, harnesses,
agents, skills, tools, connectors, operational services, storage and infrastructure integrations,
and product modules. For each meaningful boundary, define the behavior and ownership first, then
select an implementation. This does not require a new service or an interface for every private
helper. A single implementation is acceptable while its seam is explicit, tested with a
deterministic substitute and a documented replacement/recovery path. Critical components must meet
the stronger sovereignty requirements of ADR-016.

### 1. Capability, contract, adapter and binding are separate

- **Capability** is what the system can do (e.g. an existing `crm.contact.read`); a serviceKey such
  as `crm.contact.read@1` is a versioned invocable contract in the existing Core Service Catalog.
  Policy uses the existing unversioned capability taxonomy, not provider strings.
- **Port / contract** specifies the allowed inputs and outputs, semantics, side-effect class,
  evidence, errors and lifecycle for a kind of interaction. Core owns shared vendor-neutral types,
  ports and deterministic policy; product-local contracts remain with their owner until justified
  for platformization. Use versioned interfaces for satellite boundaries.
- **Adapter** translates an approved implementation into that contract. Provider SDKs and protocol
  peculiarities remain at the appropriate implementation boundary under existing ownership rules;
  never import them into Core or breach ADR-002/017. Models, harnesses, and tools are distinct
  interchangeable choices, not a single vendor-specific bundle. A tool can expose multiple
  capabilities, and one capability may have multiple eligible implementations.
- **Binding** is the reviewed record of where and how that adapter is usable. Discovery advertises
  support; it never grants permission. Runtime composes adapters, validates available bindings and
  mediates each governed execution through the existing gateway and Core policy. Data owns durable
  canonical evidence/records; Infra owns deployment; Agent OS executes; Compute admits resources;
  Sentinel verifies identity/signals. Forge and Products are clients, not competing control planes.
  See ADR-021.

Neither a model's tool call, a provider's manifest, a connector receipt, a resource lease, nor a
successful conformance test creates authority. Authenticated principal, tenant, actor, current
effective grants, risk, provenance, exact action, required approvals, data scope, budget, resource
admission and revocation must still be checked at the appropriate enforcement boundary before any
consequential dispatch. Delegation may only attenuate. The backend cannot select a more privileged
substitute.

### 2. Discover compatibility without trusting advertisements

Reuse and extend the existing Service Catalog, `HarnessExecutionProvider` seam, connector
registration/admission and resource interfaces as their owners review them. Do not build a second
gateway, policy engine, canonical registry/database, router or scheduler merely to achieve
interoperability.

A reviewed adapter manifest must describe stable adapter and implementation identity; immutable
version/digest and provenance; supported contract versions and capabilities; required input/output
schema references and semantic limits; dependency and harness/model compatibility; supported
operations (including streaming, cancellation and status lookup when relevant); determinism/eval or
conformance references; idempotency, external effect and reconciliation guarantees;
state/checkpoint/export compatibility; data classifications, trust boundary, egress and
credential-reference requirements; resource and cost/latency requirements; and status/health/expiry.
These are requirements for future typed manifests, not a new schema accepted by this ADR. Sensitive
configuration, provider topology and secrets remain private. Expose only authorized, minimal
discovery metadata.

Validate manifests against versioned schemas and independently run conformance on exact pinned
implementations; published compatibility claims are not sufficient. Admission is default-disabled
until the adapter's specific environment, capability, version and tenant binding are eligible.
Unknown, unsupported, stale, revoked or unavailable discovery/binding fails closed; no silent
selection of provider defaults or fallback to broadened scope. A capability's version changes only
for incompatible contract/semantic changes, not every provider update. Additive compatible changes
must preserve old consumers; breaking changes need an explicit new version, migration and
coexistence/deprecation plan. Do not silently downgrade a requested contract.

### 3. Separate selection from workflow and control plane

Business workflow definitions and dependent products operate on stable capability/serviceKeys,
approved constraints and canonical references. They must not depend on vendor-specific model IDs,
SDK types, tool argument dialects, session IDs, credentials or provider-only history to define
business behavior. Provider-specific extensions stay behind the adapter; unsupported optional
behavior is identified explicitly, not simulated as success.

Resolve the eligible adapter, model and harness at the reviewed composition/selection boundary. A
candidate model must meet required modality, context, tool-use/eval, sovereignty and resource
constraints; a candidate harness must meet the authorized workflow and workspace isolation
constraints. Validate the actual combination and each tool capability, including compatibility with
checkpoint format. Recommendations may compare measurable quality, cost and latency among eligible
choices; ranking never authorizes an action.

Record selected implementation/version and artifact digest where applicable, route/binding/policy
versions, run/execution/request identity, input contract version, correlation and normalized result
evidence, using canonical records and appropriate data minimization. Pin active executions to their
reviewed binding. A replacement can take new eligible work only after qualification. A
running/uncertain execution cannot silently transition to another backend: drain, or
stop/checkpoint/reconcile and verify compatibility before any separately permitted resume. Never
copy live provider credentials or opaque session state to a new adapter. For a harmless
deterministic local capability without a persistent task, a compatible in-boundary substitution may
be pre-authorized within a reviewed profile.

A change in trust boundary, allowed data/egress, credentials or identity, effective permission/risk,
effect semantics, resource/spend commitment, or other material payload/approval assumptions requires
new explicit scoped authorization under existing governance. Routine version selection within the
exact prequalified policy is not a waiver of deployment gates. No adaptive fallback to public
inference for proprietary or unknown content (ADR-016/017/018); no automatic substitution of a
weaker authentication or safety implementation.

### 4. Normalize outcomes; retain reconciliation and canonical state

Map implementation outcomes to the existing canonical contract without erasing meaningful provider
differences. Distinguish success, definite failure, cancellation, unavailability and indeterminate
effects; do not mark acceptance, an HTTP response, or a claimed success as a verified outcome.
Missing data or unsupported fields are unknown/unsupported, not fabricated values. Sanitize/redact
provider errors, retain traceable evidence and cost. Persist only authorized canonical references
and outcomes; opaque implementation details are subordinate.

Keep stable logical execution and idempotency keys and reconcile the original provider's immutable
effect identity/receipt before treating a lost response as terminal. A guarantee offered by one
provider or account is not inherited by another. Do not blindly replay or retry an uncertain
mutation, including under a different adapter: no new key or cross-provider retry in lieu of
reconciliation. Retry only if policy and positively established effect status or demonstrated
provider de-duplication within that exact scope allow it. Unknown outcomes remain explicit
reconciliation-required; cancel only when possible and verify actual cessation. Never double-run a
real side-effecting workflow as shadow comparison; use isolated synthetic/read-only evaluation, or a
separately authorized single-execution canary.

AION controls authoritative data, key and history retention, stable internal IDs and portable
canonical artifacts/checkpoints under ADR-016. Provider references are mapped and
tenant/installation scoped; changing a backend does not change the authority or transfer the
source-of-truth designation. External SoE working sets continue under their separately authorized
schema/ownership (ADR-019); this ADR grants no new CRM entity schema, migration or cross-provider
synchronization. Document data export/restore and state transformation, validate checksums and
compatibility, preserve lineage, revoke old bindings and prove recovery. If an approved substitute
cannot meet the contract, remain unavailable, fail closed or queue within the authorized workflow's
expiry. Never pretend arbitrary state formats are interchangeable.

## Alternatives Considered

- **Hard-code today's backend or unified vendor into each workflow.** Rejected: repeated
  integrations, expensive rewrites and vendor-shaped authority/state.
- **One universal provider/protocol and opaque automatic fallback.** Rejected: semantic differences,
  lost security/effect guarantees and another dependency above Core. Existing proven protocols are
  useful adapters, not the source of authority.
- **Unrestricted adapter discovery/plugin activation.** Rejected: untrusted manifests, undisclosed
  egress, authority amplification and unsafe writes.
- **Capability-owned, versioned ports and independently qualified adapters (chosen).** Preserve
  semantics, governance and canonical data; introduce only abstractions justified by active work and
  measured reuse.

## Consequences

### Positive

- Replace qualified models, harnesses and tools independently; reuse workflows and product interfaces.
- Compare cost, performance and quality per actual outcome while maintaining provenance and security.
- Preserve system operation and knowledge across backend outages, provider changes and
  local/sovereign infrastructure evolution.

### Negative

- Maintaining contracts, compatibility matrices, adapters, realistic fixtures, version
  transformations and recovery tests costs engineering time.
- Not all implementations are equivalent; some capabilities or in-flight sessions will fail closed
  or need controlled migration rather than instant switching.
- Isolation, approval and release evidence constrain rollout speed by design. Prefer bounded
  adoption driven by missions over speculative platform rewrites.

## Implementation Notes

### Incremental migration path (proposal, not activation)

| Slice / owner | Reuse and next bounded proof |
| --- | --- |
| Core / Runtime / Data | Inventory ServiceDefinition and existing ports, register adapter/version descriptors against canonical capabilities, test deterministic selection and negative cases in a disposable fixture; review any needed contract and persistence changes with the coordinated release set. No new canonical registry or serving pin. |
| Agent OS / Forge / UHP / Grok / products | Preserve ADR-011 `HarnessExecutionProvider` and normalized result seam, existing HarnessRouter adapter and gating. Forge's disabled EnginePort and Grok AIO-115 reference contract remain subordinate; AIO-131 calls for a synthetic issue/worktree and human-reviewed artifact. Prove the same approved fixture with two harness or model configurations; no proprietary egress, public inference fallback, live worker, credentials, auto-merge or deployment. Real bindings require separate identity/security and activation review. |
| Model routing / Skills / Tool adapters | Preserve ADR-017 inference classification and ADR-018 external gateway. Use an existing bounded local model or fake/deterministic adapter in offline tests; check tool-use and output quality, model/harness pairing, exact capability scope, no unapproved data exposure. Extend tool interfaces only as a mission demonstrates need. |
| CRM / other external services | Retain `crm.*` and existing fake/live backend seam; prove GHL/Twenty contract equivalence on synthetic fixtures, explicit unsupported capabilities, tenant-scoped provider ID maps and uncertain outcomes. Follow ADR-019 and CRM-001 A–D; no cutover, live CRM writes, protected records, dual writes or production activation here. |
| Connector / Action Engine | Extend the existing Runtime Connector Registry / UIF-003 candidate rather than a competing ingress. Verify source/installation/identity binding, revision, expiry, replay, canonical receipt/linkage; inert intake never confers dispatch. Keep current disabled and disposable boundaries. Review approved dispatch state/evidence and Data persistence before connecting real clients. |
| Compute / Sentinel / Infra / Workspace | Preserve separate resource admission/lease and identity verification contracts. Require equivalent lease/fencing/capacity/security properties and independently verified identity issuer/audience/bindings/revocation before replacing implementations; no unsafe auth fallback. Infra owns signed immutable artifacts, environment, private network/egress, rollback; Workspace reads authorized projections. AION-NODE-001 stays inspection-only. |

### Required implementation acceptance evidence

For the relevant boundary and active mission, record exact commits, artifact identities, contract
versions, environment, independent review and test results. No item is represented as passed by this
ADR.

1. **Contract + swap:** same unchanged governed workflow executes against deterministic fixture and
   a second compatible implementation/configuration (or a documented test double for initial seam
   proof). Validate inputs, normalized outputs, semantic constraints, optional unsupported features
   and independent model/harness/tool choices; record implementation provenance.
2. **Version + discovery:** old consumer remains compatible; unsupported version, forged/unreviewed,
   revoked, expired, unavailable or incompatible binding is denied; no implicit downgrade or default
   provider. Exact provider/model/harness combinations are tested.
3. **Authority + isolation:** tenant/principal/actor mismatch, missing/revoked permissions,
   over-budget/scope, unauthorized data/egress, missing approval and untrusted manifest/instruction
   cannot cause a dispatch. Verify deny-by-default admission, credential separation and unchanged
   risk. Resource leases and receipts alone cannot cause execution.
4. **Effect + continuity:** challenge process crash, lost acknowledgment, cancellation uncertainty
   and restart before/after provider effect; preserve same execution identity, no blind replay or
   cross-provider substitution; reconcile explicit indeterminate state. Test provider
   incompatibility and interrupted cutover without duplicate side effects or false completion.
5. **Data + recovery:** canonical record, access controls, scoped references and audit survive
   swap/rollback/provider outage. For critical workloads show offline or sovereign operating path,
   export/restore/checkpoint integrity, safe old-binding retirement and retained history. Ensure no
   protected data leaks. Check applicable schema/rollback compatibility.
6. **Quality + economics:** compare task-specific eval pass rates, accepted outcome, resources, cost
   and latency to reviewed limits. Test budget exhaustion and fail-closed availability; no synthetic
   result or recommendation claims live value.
7. **Release readiness:** separately review security, supply-chain provenance, exact adapter and
   coordinated dependency lock, scoped migration/cutover/rollback, actual deployment identity and
   environment authorization. Test results or this principle do not confer staging/production
   authorization.

## Follow-up Decisions

- Inventory actual contracts, implementation-specific assumptions and duplicate integration
  surfaces; prioritize active missions and critical seams, not sweeping rewrites.
- Assign exact interface/version schema, manifest location, lifecycle and conformance harness to
  their existing owners through scoped implementation work; do not create extra services or data
  authority.
- Select replacement implementations or protocols only on capability, measured evidence and
  separately reviewed sovereignty/security constraints.

All prior accepted ADRs and independent gates remain binding. This architecture decision authorizes
no paid creation, credentials, external calls, live workers, provider/CRM cutover, hardware or
settings changes, release pins, staging/production deployment or approval bypass. G0, GE-001,
CRM-001 A–D and AIO-121/122/123/124 retain their independent evidence and authorization
requirements. ADR-022/023 remain strictly scoped; this establishes no additional exception. Existing
serving artifacts and release/rollback identities remain unchanged.
