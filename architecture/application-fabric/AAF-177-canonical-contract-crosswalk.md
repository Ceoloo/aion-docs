# AAF-177 — Canonical Contract Crosswalk

- **Program:** AAF-M001
- **Issue:** [AIO-177](https://linear.app/aion-empire/issue/AIO-177)
- **Decision basis:** [RFC-001](RFC-001-aion-application-fabric.md), [ADR-026](../../adr/ADR-026-aion-application-fabric.md), repository inventory
- **Review date:** 2027-01-01
- **Status:** Proposed canonical mapping; dependent security contracts remain open
- **Scope:** Contract-level design only. No application code, schema, migration, credential, runtime configuration, deployment or provider change.

## 1. Executive decision

AAF must be implemented as a thin contract composition over existing Core, Runtime, Sentinel and Data ownership. The crosswalk yields four decisions:

1. **Authorization:** AAF does not define an AAF-specific grant or a parallel signed envelope. AIO-169 owns the canonical signed per-operation envelope; AIO-170 owns effective capability-grant semantics and revocation. Core `DelegatedAuthority` / `AutonomyGrant`, Runtime dispatch checks and Sentinel-authenticated principal binding remain source primitives. The AAF request is an input to those controls, not authority.
2. **Application connection:** the current Data `connector_bindings` contract is intentionally satellite-specific. Do not broaden its source enum or reinterpret it as an app connection. Add one narrow Data-owned `application_connections` record only if RFC's application-installation lifecycle needs durable tenant/app/account identity independent of a particular adapter grant. It stores opaque references and metadata only; no secret material.
3. **Adapter manifest:** do not add a second service catalog or registry. Add a small versioned `AdapterManifest` contract in Core, referenced from `ServiceDefinition.metadata` initially or promoted to a typed optional reference if the metadata's untyped shape proves inadequate. Runtime loads an allowlisted, immutable manifest and binds it to the service and deployed adapter artifact. Manifest is descriptive, never authority.
4. **Draft artifact:** internal draft content is a Data-owned business artifact, not a `revenue_sessions` checkpoint, `Result`, `Outcome`, event or external side effect. Add a narrow `artifacts` / `artifact_versions` persistence contract (or equivalent immutable artifact repository) owned by Data. Runtime alone writes through the Data port; Core owns artifact capability and policy semantics; human-review UI reads through authorized Runtime paths.

These are proposed additive contracts, not implementation authorization. AIO-169 and AIO-170 remain In Progress and must settle their canonical shapes before the AAF envelope mapping can be considered final.

## 2. RFC-001 field-by-field crosswalk

Legend: **Existing** = direct canonical owner; **Compose** = represented by combining existing types; **Gap** = no verified canonical field/type; **Deferred** = intentionally belongs to a later contract or runtime-specific implementation.

### 2.1 Application definition (§5.1)

| RFC-001 field | Existing owner / exact field | Coverage | Crosswalk decision |
|---|---|---|---|
| `application_id` | Data: no general application entity; Runtime's connector source is a fixed internal-satellite enum | Gap | Add stable `applicationId` to the proposed application-connection record and manifest. Do not overload `source`. |
| `display_name` | Core `ServiceDefinition.description` is service text, not app identity | Gap | Descriptive manifest field only; not an authorization input. |
| `application_class` | Core `Capability` taxonomy classifies operations, not installed applications | Gap | Manifest enum/string classification; do not add a second capability taxonomy. |
| `owner_boundary` | Core `ServiceDefinition.owner`; repository ownership; no app-installation owner field | Partial | Reuse service owner for operation accountability; manifest records adapter owner and external authority boundary. |
| `supported_capabilities[]` | Core `ServiceDefinition.capability`, `requiredPermissions[]`, `tools[]`; `ServiceKey` | Existing | Derive from the versioned service catalog; manifest references ServiceKeys, never a parallel capability list authority. |
| `lifecycle_state` | Core `ServiceStatus` = active/inactive/deprecated; Data connector binding lifecycle | Partial | App connection has its own active/suspended/revoked lifecycle. Qualification state belongs to manifest/attestation, not service status. |
| `data_classification` | Core `AuthorizationRequest.resourceDataClasses[]`; policy actor allowed-data checks | Partial | Use existing policy vocabulary and require a declared manifest classification; no new policy engine. |
| `policy_profile_ref` | Core policy engine and service catalog; no app-specific profile reference identified | Partial | Reference existing policy/service configuration; do not create a new policy-profile registry. |

### 2.2 Connection reference (§5.2)

| RFC-001 field | Existing owner / exact field | Coverage | Crosswalk decision |
|---|---|---|---|
| `connection_id` | Data `connector_bindings` has a binding identity but is satellite-specific | Partial | New Data `application_connections.connection_id`; immutable identity. |
| `tenant_id` | Core `ExecutionScope.tenantId`, `Command.tenantId`; Data tenant/RLS; Runtime tenant context | Existing | Always derive from authenticated Runtime context and verify equality; never trust adapter input. |
| `application_id` | No general app registry | Gap | FK/reference to stable manifest application identity; no global user-facing marketplace. |
| `external_account_ref` | Data connector binding source/instance; CRM backend workspace/location refs | Partial | Opaque provider account/workspace reference only; no token or credential. |
| `identity_binding_ref` | Sentinel OIDC principal → actor binding; Data principal bindings | Existing / compose | Reference authenticated principal binding; never accept a self-asserted principal ID from adapter payload. |
| `credential_ref` | No canonical AAF credential-reference type verified | Gap | Runtime secret broker/provider configuration owns secret resolution. Data may persist an opaque broker reference only after that owner is established. Never persist secret bytes. |
| `rotation_version` | No generic application credential rotation contract verified | Gap | Keep with credential-broker metadata; expose only monotonic opaque version to connection metadata if required. |
| `granted_scopes[]` | Core `DelegatedAuthority.dataScopes`, `capabilities[]`; Data connector binding `permissions` / `capabilities` | Compose | Separate provider scopes from AION capabilities. Effective operation authority is intersection of connection scopes, AIO-170 grant and Core policy. |
| `resource_scope` | Core `ExecutionScope`, `AuthorizationRequest.resourceRefs[]`, `resourceTenantId`; `DelegatedAuthority.dataScopes[]` | Existing / compose | Use trusted tenant plus exact resource refs; provider-specific scope normalized by adapter but cannot widen grant. |
| `lifecycle_state` | Data connector binding status/version/history | Partial | Keep separate app connection lifecycle; changes are operator-controlled, versioned and auditable. |
| `validated_at` | No generic connection validation field | Gap | Add nullable timestamp to app connection metadata; operational health is not authority. |
| `expires_at` | Core `DelegatedAuthority.expiresAt`; Data connector binding expiry | Existing / compose | Grant expiry is authoritative for a grant; connection expiry is a separate availability boundary. |
| `revoked_at` | Core `DelegatedAuthority.revokedAt`; Data binding status/history; AIO-170 owner | Existing / compose | AIO-170 effective grant revocation and connection disable/revoke both fail closed; one does not replace the other. |

**Connection lifecycle decision:** keep three separate state dimensions:
- application connection: `pending_validation | active | degraded | suspended | revoked`;
- adapter qualification: `unqualified | qualified | suspended | revoked`;
- per-operation capability grant: AIO-170-defined state and expiry.

Do not collapse these into Core `ServiceStatus` or the existing satellite binding state. Effective dispatch requires all three to be eligible.

### 2.3 Adapter manifest (§5.3)

| RFC-001 field | Existing owner / exact field | Coverage | Crosswalk decision |
|---|---|---|---|
| stable adapter identity | Core execution adapter/registry ports; no manifest identity | Partial | Add `adapterId` and `adapterVersion` to typed manifest. |
| owner | Core `ServiceDefinition.owner` | Existing / compose | Service owner remains accountable for capability; manifest records implementation owner. |
| immutable version | Core `ServiceDefinition.version` versions service contract, not binary | Partial | Distinguish service contract version from adapter implementation version. |
| artifact digest/provenance | Core `Provenance`; no adapter digest field in ServiceDefinition | Partial | Manifest requires immutable OCI/artifact digest and provenance reference. Runtime verifies loaded artifact identity against allowlisted manifest. |
| supported capability contract versions | Core `ServiceKey`, `ServiceDefinition.capability` | Existing | Reference exact ServiceKeys and capability contract versions. |
| input/output schema references | Core `ServiceDefinition.inputSchemaRef`, `outputSchemaRef`; Tool schemas | Existing | Reuse; no second schema catalog unless schema authority is explicitly established. |
| semantic limits | Core service metadata / policy; no standard manifest fields | Partial | Add bounded request/response size, result count, allowed operations and field-level semantics in manifest. |
| required scopes | Core `DelegatedAuthority.dataScopes`; AIO-170 grant | Compose | Declare requirements in manifest; actual authority is computed at dispatch, never from manifest alone. |
| resource constraints | Core `AuthorizationRequest.resourceRefs[]`, `ExecutionScope` | Existing / compose | Use exact resource scope and enforce at adapter boundary. |
| data classifications | Core `AuthorizationRequest.resourceDataClasses[]` | Partial | Manifest declares reads/writes; Core policy decides whether actor may access. |
| egress/trust boundary | Runtime egress controls / ADR-018; no manifest field verified | Partial | Manifest declares egress destinations/classes; Runtime policy is authoritative and defaults deny. |
| credential requirements | Runtime provider config; no common typed contract verified | Partial | Manifest may name credential class/reference requirement, never credential value. |
| timeout | Runtime adapter implementation-specific | Partial | Add required timeout bound to manifest and enforce centrally in Runtime. |
| retry | Runtime adapter-specific | Partial | Declare safe retry classes; Runtime applies bounded retry only when operation semantics permit. |
| idempotency | Core/Data execution identity and external side-effect ledger for external mutations | Partial | Define operation idempotency class/key contract; internal artifact idempotency uses artifact repository. |
| cancellation | No general adapter cancellation contract verified | Gap | Manifest must declare `cooperative | unsupported`; Runtime must not imply cancellation if upstream cannot guarantee it. |
| uncertain-effect semantics | Data external side effects for external mutations; no generic read/draft contract | Partial | Manifest declares `none | read_only | idempotent | indeterminate_possible`; preserve explicit indeterminate result and never blind replay. |
| conformance evidence | Core `evalRefs[]`, Data `evaluation_results`, Core security evidence | Compose | Reference test/evaluation evidence; qualification is separate from a runtime grant. |
| health/expiry metadata | Data binding expiry; no adapter qualification record | Gap | Health is operational telemetry, not permission. Qualification expiry/revocation belongs to controlled manifest admission metadata. |

**Minimal manifest shape (proposed):**

```ts
type AdapterManifest = {
  manifestVersion: 1;
  applicationId: string;
  adapterId: string;
  adapterVersion: string;
  artifactDigest: string;          // immutable sha256/OCI digest
  owner: string;
  serviceKeys: ServiceKey[];       // exact Core catalog operations
  schemas: Array<{ serviceKey: ServiceKey; inputSchemaRef: string; outputSchemaRef: string }>;
  requiredScopes: string[];        // provider scopes, not AION grants
  dataClassifications: string[];
  egressProfile: string;           // resolved by Runtime policy, never grants egress
  limits: { maxRequestBytes: number; maxResponseBytes: number; timeoutMs: number; maxItems?: number };
  retry: "never" | "safe-idempotent-only";
  idempotency: "required" | "not-applicable";
  cancellation: "cooperative" | "unsupported";
  uncertainEffect: "none" | "possible";
  conformanceRefs: string[];
};
```

This is a minimal proposed schema for review, not an approved source type. The initial manifest is code/config reviewed with the adapter; it is not a self-service registry record. Runtime may cache the manifest only if each dispatch binds to immutable digest and fresh grant/connection state.

### 2.4 Runtime authorization envelope (§5.4)

| RFC-001 field | Canonical owner | Coverage | Crosswalk decision |
|---|---|---|---|
| `grant` | AIO-170; Core `AutonomyGrant` / `DelegatedAuthority`; Data grant persistence | Partial | AIO-170 defines effective scoped capability grant and revocation. AAF references its grant ID/version; does not mint a second grant. |
| `execution` | Core `Command.executionId`, Execution, Run; Data executions | Existing | Runtime binds envelope to the exact execution and parent/root lineage. |
| `tenant` | Core `ExecutionScope.tenantId`, Command tenant; Runtime tenant context | Existing | Trusted context only; cross-tenant mismatch denies. |
| `actor` | Core `Command.actor`, Actor; Runtime authenticated Principal mapping; Sentinel | Existing | Runtime derives actor from authenticated principal binding; payload claim is not authority. |
| `mission` | Core `Command.missionId`, ExecutionLineage | Existing | Bind to exact mission; no cross-mission reuse. |
| `capability` | Core `Capability`, `ServiceDefinition.capability`, `ServiceKey` | Existing | Bind exact capability and versioned service key. |
| `connection` | Proposed Data application connection | Gap | Bind exact immutable connection ID and current connection version. |
| `resource scope` | Core `ExecutionScope`, `AuthorizationRequest.resourceRefs[]`, `DelegatedAuthority.dataScopes[]` | Existing / compose | Canonical normalized resource allowlist; adapter must enforce it. |
| `purpose` | Core `AuthorizationRequest.objective`; Command metadata | Partial | Bind bounded purpose string/enum; avoid arbitrary unvalidated metadata as policy. |
| `input digest` | No exact signed input-digest field verified in Core | Gap / AIO-169 | AIO-169 must define canonical serialization and digest coverage; include service key and normalized resource scope. |
| `contract version` | Core `ServiceKey`; proposed manifest version | Existing / compose | Bind both service contract key and manifest/adapter digest. |
| `policy version` | Core policy engine/version configuration; Runtime policy evaluation | Partial | AIO-169 defines exact policy-version claim semantics; dispatch must reject stale/unknown policy versions as required by the security contract. |
| `issuer` | Sentinel / Runtime trust boundary | Partial | AIO-169 owns issuer identity and trust configuration; accept only configured Runtime issuer. |
| `audience` | No existing AAF field; AIO-169 requirement | Gap / AIO-169 | Audience identifies the exact Runtime adapter dispatch boundary/service class; no cross-service token reuse. |
| `issued_at` / `expires_at` | Core authority expiry; Data binding expiry | Partial | AIO-169 owns envelope timestamps and skew rules; grant and connection expiries remain independent upper bounds. |
| `nonce` | No existing Core/Data nonce contract verified | Gap / AIO-169 | AIO-169 owns nonce generation, uniqueness, durable/atomic replay consumption and retention semantics. |
| `signature` | No existing signed-envelope type verified | Gap / AIO-169 | AIO-169 owns algorithm, key ID, canonical bytes, signature validation and rotation/trust policy. |
| `revocation` | AIO-170; Runtime dispatch guard; Data grant/binding state | Partial | Re-fetch effective grant and connection state immediately before every operation; stale preflight is not dispatch authority. |

#### Authorization composition

The effective allow decision for one adapter operation is:

`authenticated principal → current principal-to-actor binding → current tenant → active app connection → qualified immutable adapter manifest → AIO-170 effective grant → Core policy/service/approval checks → AIO-169 valid signed envelope → Runtime final dispatch recheck`.

Every stage is conjunctive. A failure, missing record, stale version, ambiguous state, invalid signature, expired envelope, replay, scope mismatch, input digest mismatch or revoked grant/connection denies.

**AIO-169/AIO-170 boundary:**
- **AIO-169** owns signed envelope wire format, canonicalization, issuer/audience, signature/key ID, nonce/replay, issue/expiry, input digest binding and tamper/negative tests.
- **AIO-170** owns grant identity, subject/actor, tenant, capability/service scope, resource/data scopes, explicit-deny precedence, expiry, revocation, version/freshness and final-dispatch revocation race tests.
- **Core** owns semantic capability/service/policy/authority contracts. Existing `DelegatedAuthority` and `AutonomyGrant` are authority primitives but are not automatically equivalent to the final AIO-170 capability grant.
- **Sentinel** owns authenticated identity/trust boundary and the security integration required to verify principal binding and accepted grant/envelope state. It must not become a second Runtime gateway.
- **Runtime** constructs/validates the per-operation envelope at dispatch, obtains current effective grant and policy state, binds request/resource/input, consumes replay protection and invokes the adapter. No adapter can mint or self-validate authority.
- **Data** persists canonical grant/binding state and required replay/evidence records only under the finalized AIO-169/AIO-170 persistence contracts.

Do not add an AAF `grant`, `authorizationToken`, `capabilityGrant` or `signedEnvelope` type before AIO-169/AIO-170 settle the shared schema. AAF's only additional binding requirement is connection ID/version and adapter manifest digest, supplied as claims/context to the canonical envelope.

### 2.5 Artifact (§5.5)

| RFC-001 field | Existing owner / exact field | Coverage | Crosswalk decision |
|---|---|---|---|
| `artifact_id` | No generic Data artifact ID/repository verified | Gap | New Data-owned immutable artifact ID. |
| `tenant_id` | Core/Data tenant scope and RLS | Existing | Required, derived from Runtime execution. |
| `mission_id` | Core Command/Mission/ExecutionLineage | Existing | FK/reference to canonical mission. |
| `execution_id` | Core Command/Execution; Data executions | Existing | Required provenance and idempotency scope. |
| `content` | Core Result/Outcome carry execution output, not durable human-review business artifact lifecycle | Gap | Data artifact version stores content or encrypted object reference; never store in `revenue_sessions`. |
| `content_type` | No generic artifact type contract | Gap | Add validated media/content type and schema version. |
| `source_references` | Core `Provenance`, `Event`, execution evidence; Data `interoperability_links` | Compose | Store normalized source refs and provenance IDs; interoperability link remains correlation only. |
| `provenance` | Core `Provenance`, `AgentSecurityEvidence`; Data events/executions | Existing / compose | Reference existing evidence chain; artifact does not duplicate audit event log. |
| `model/adapter/contract` versions | Core provenance; proposed adapter manifest | Partial | Store immutable version/digest references in artifact metadata. |
| `validation_findings` | Core evaluation refs / Data `evaluation_results` | Partial | Store validation outcome and evaluation references, not a parallel evaluator. |
| `status` | No human-review artifact lifecycle | Gap | Minimal lifecycle: `pending_human_review | approved | rejected | superseded`; transition authority is Runtime/human review. |
| `delivery_status` | Data `external_side_effects` tracks external mutation, not internal draft | Partial | Persist `not_sent` on draft; external delivery remains absent from AAF-M001. Do not create side-effect row for a non-effect. |

**Ownership decision:** Data owns the durable artifact record and immutable content versions. Core owns `artifact.create_draft@1` / `artifact.get_draft@1` service semantics only after catalog review; reuse existing catalog entries if already present rather than duplicate. Runtime owns authenticated create/read and human-review transitions through the existing gateway. The review surface is a client. Adapters return normalized source data and never write artifact storage directly.

**Minimum persistence proposal (not migration-ready):**
- `artifacts`: `artifact_id`, `tenant_id`, `artifact_type`, `current_version`, `status`, `mission_id`, `execution_id`, `created_by_actor_id`, `created_at`, `updated_at`.
- `artifact_versions`: `artifact_id`, `tenant_id`, `version`, `content_type`, `content` or protected object ref, `content_sha256`, `source_refs`, `provenance_refs`, `validation_refs`, `model_ref`, `adapter_manifest_digest`, `created_at`.
- unique idempotency constraint scoped to `tenant_id + mission_id + execution_id + input_digest` (or an explicit artifact idempotency key with same-input conflict semantics).
- tenant RLS plus explicit tenant predicates; immutable version rows; controlled status transition and append-only status history/evidence.
- no credentials, raw tokens, unrestricted external content, or secrets in content/metadata. Apply data classification, redaction and retention before persistence.

A separate artifact migration must not be assigned a migration number until Data's missing/reserved migration lineage is reconciled.

### 2.6 Audit/evidence (§5.6)

| RFC-001 field | Existing owner / exact field | Coverage | Crosswalk decision |
|---|---|---|---|
| actor / tenant / mission / execution | Core Actor, Command, ExecutionScope, Mission/Execution; Data execution/event records | Existing | Reference canonical IDs. |
| capability | Core Capability / ServiceDefinition / ServiceKey | Existing | Persist exact service key and capability. |
| connection | Proposed Data app connection | Gap | Include connection ID and version in evidence context. |
| adapter version/digest | Proposed manifest + Core Provenance | Partial | Record immutable manifest digest and provenance. |
| policy version | Core policy / Runtime evaluation | Partial | AIO-169 exact binding contract; include evaluated version. |
| grant reference | AIO-170 + existing Core authority | Partial | Reference canonical grant ID/version, not copied grant payload. |
| source references | Core Provenance; Data interoperability links | Existing / compose | Record source IDs/URI refs and hashes; minimize personal data. |
| input/output hashes | No generic AAF evidence fields verified | Gap | AIO-169 input digest plus Core/Data evidence references; output hash in artifact version. |
| result/outcome/timestamp | Core Result/Outcome/Event; Data execution/evidence | Existing | Reuse canonical event and execution outcome. |
| approval/denial reason | Core ApprovalRequest / policy decision; Runtime dispatch evidence | Existing / compose | Reference approval and stable reason code. |

Do not introduce a second audit ledger. Add only missing evidence attributes to existing canonical records after the AIO-169/AIO-170 field mapping is frozen.

## 3. Smallest application-connection addition

### Decision

Do **not** extend current UIF-002 `connector_bindings` source enum to Obsidian, GHL or Twenty. Its contract is deliberately scoped to AION satellites (`paperclip`, `forge`, `herdr`, `action-engine`, `agent-os`), principal kind, source instance and the narrow `reference.read` / `intent.submit` actions. Its admission result is explicitly preflight, not a durable execution token. Widening it would mix internal satellite identity with tenant-owned third-party app accounts.

Add a Data-owned `application_connections` table/contract only if an application installation must be independently managed from adapter qualification and per-operation grants. Minimum fields:

`connection_id, tenant_id, application_id, external_account_ref, identity_binding_ref, credential_ref?, credential_rotation_version?, granted_provider_scopes[], resource_scope_ref, status, version, validated_at?, expires_at?, revoked_at?, created_at, updated_at`.

Rules:
- immutable identity tuple: `tenant_id + application_id + external_account_ref + identity_binding_ref`; revoke and replace rather than mutate identity;
- default disabled/pending validation; operator-provisioned in V1, no self-service write path;
- opaque refs only; no credential values, endpoint secrets or tokens;
- provider scopes are not AION capabilities;
- version/history and append-only change evidence follow the Data connector-binding precedent;
- RLS + explicit tenant predicates; Runtime fresh lookup before every adapter operation;
- no connection row itself authorizes any capability.

If the synthetic proof can use fixed test fixture connections without durable connection lifecycle, defer this table until sandbox admission. That is the preferred smallest path for AAF-M001 mock mission.

## 4. Smallest adapter-manifest addition

One Core contract `AdapterManifest` as defined in §2.3; no new registry service, database catalog, API or deployable process. The service catalog remains canonical for operations. Manifest maps exact `ServiceKey` values to immutable adapter implementation digest and conformance evidence.

For mock AAF-M001, the manifest can be a checked-in test fixture and Runtime allowlist entry. It must not enable external connections. A production/sandbox manifest admission lifecycle is a later gate. `ServiceDefinition.metadata` may carry a manifest reference during the proof; do not place the full manifest in arbitrary metadata as the permanent schema.

## 5. CRM-specific crosswalk

- Reuse Runtime `CrmBackend` and existing provider selection. No new CRM adapter abstraction.
- AAF-M001 calls only read semantics (`contact.read`, `contact.search`, `conversation.read` or the accepted catalog equivalent). `isCrmReadAction` currently recognizes reads/searches; all other mutation kinds must remain excluded.
- Do not use `conversation.send`, `message.send`, `contact.update`, `note.create`, `task.create` or any CRM mutation in AAF-M001.
- RFC labels `crm.get_contact.v1` and `crm.list_activities.v1` are logical names only until mapped to existing ServiceKeys. Avoid duplicate services.
- AIO-143 remains Backlog; do not claim the provider-neutral contract is fully accepted. Existing GHL default / Twenty gated selection remains unchanged.

## 6. True gaps versus existing ownership

### True gaps requiring a future contract or explicit deferral
1. Generic application identity and tenant application-connection lifecycle.
2. Typed immutable adapter manifest and implementation digest binding.
3. Credential broker reference and rotation-version contract.
4. Adapter cancellation and uncertain-effect semantics as normalized contract fields.
5. Generic durable human-review artifact/content-version repository.
6. Canonical signed envelope fields for nonce, audience, signature, input digest and replay state (owned by AIO-169, not AAF).
7. Canonical capability grant scopes, explicit-deny, expiry and revocation race semantics (owned by AIO-170, not AAF).
8. Stable app/connection and adapter digest references in evidence.

### Existing owners that must be reused
- Capability/service/version/schema: Core `Capability`, `ServiceKey`, `ServiceDefinition`, `Tool`.
- Principal/actor: Sentinel-authenticated principal plus Data principal binding and Core Actor.
- Tenant/resource scope: Core `ExecutionScope`, `AuthorizationRequest`, `DelegatedAuthority.dataScopes`; Data RLS.
- Authority: Core `DelegatedAuthority`, `AutonomyGrant`; AIO-170 final grant contract.
- Command/mission/execution: Core Command/Mission/Execution/Run and Data execution persistence.
- Approval/policy: Core ApprovalRequest/policy engine and Runtime gateway/catalog gates.
- Dispatch/revocation recheck: Runtime dispatch guard plus AIO-170 effective grant state.
- Provenance/evaluation: Core Provenance/AgentSecurityEvidence; Data evaluation_results/events.
- CRM provider seam: Runtime CrmBackend.

## 7. AIO-169 / AIO-170 reconciliation actions

| Owner | Required security output before AAF envelope mapping is frozen | AAF dependency |
|---|---|---|
| AIO-169 | Canonical signed-envelope schema, canonicalization, signature algorithm/key ID, issuer/audience, issue/expiry/skew, nonce/replay consumption, input digest, tamper tests | AAF supplies connection ID/version and adapter digest as bound claims/context; does not define envelope |
| AIO-170 | Canonical grant schema/ID/version, subject/tenant, service/capability and resource/data scopes, deny precedence, expiry, revocation, freshness and final-dispatch race tests | AAF intersects provider scopes and app connection state with effective grant |
| Sentinel | Identity binding and trust integration; verification boundary for accepted envelope/grant; revocation signal semantics | No independent AAF auth service |
| Runtime | Final per-operation construction/validation and dispatch enforcement | Sole adapter dispatch boundary |
| Core | Canonical policy and authority semantics | No duplicate grant type |
| Data | Canonical persistence, version/history and replay/evidence storage where specified by security contracts | No AAF-owned grant/replay ledger |

AIO-169 and AIO-170 remain **In Progress**. AIO-170's issue record states that runtime autonomy-grant issuance has partial implementation, while grant mapping, expiry, revocation race, replay and staging evidence remain incomplete. AIO-169's issue record calls for mapping the existing Runtime payload/approval binding and specifying canonicalization plus negative tests. Therefore the crosswalk is a proposed alignment, not proof those controls exist end-to-end.

## 8. Required acceptance checks before AIO-177 closes

- [ ] RFC-001 every field above has an owner or an explicit gap/defer decision.
- [ ] AIO-169/AIO-170 publish accepted schemas and evidence; AAF references exact versioned outputs.
- [ ] Sentinel principal binding and trust/verification boundary is confirmed against exact pinned source.
- [ ] Runtime dispatch validates connection ID/version, manifest digest, resource scope and input binding using the accepted envelope.
- [ ] No AAF code path bypasses the existing Runtime gateway.
- [ ] Synthetic mock mission uses fixture connections and manifests; no new live connection persistence is required for the proof.
- [ ] Data artifact schema/repository design is reviewed independently, with RLS, idempotency, version immutability, retention and review-state transitions.
- [ ] CRM service keys are reconciled with existing catalog and AIO-143; no duplicate services or provider cutover.
- [ ] Migration lineage and reserved numbers are checked before any new Data migration.
- [ ] No production activation, external write/send, credential provisioning or deployment is inferred from this document.

## 9. Verification boundary

This crosswalk is based on RFC-001 and the repository inventory, with direct source inspection of Core ServiceDefinition, Command, ExecutionScope/AuthorizationRequest, DelegatedAuthority, Runtime connector admission, dispatch guard and CRM port, and the Data connector-binding architecture note. AIO-169 and AIO-170 issue descriptions were retrieved from Linear. The current crosswalk does not claim a complete Sentinel source audit, local build/typecheck, integration test, migration test, live database inspection or runtime deployment verification.

Repository baselines inherited from AAF-177 inventory:
- Core: `2e9482cf24a6bff1841feeea297890e830335a01`
- Data: `7bc5e8a625b424b6cb23a3356f688c427affb0c4`
- Runtime: `24fd93a21552c204d17a69a130ab74a7231bf295`
- Sentinel pin recorded by Runtime dependency manifest: `b2ff8d26e0a0c2ed3265bb72440f346fc15d80b7`

No source code, database schema, migration, dependency pin, environment, credential, IAM, deployment or provider selection was modified.
