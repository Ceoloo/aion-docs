# AAF-177 — Repository Contract Inventory

- **Program:** AAF-001 / AAF-M001
- **Issue:** [AIO-177](https://linear.app/aion-empire/issue/AIO-177)
- **Review date:** 2027-01-01
- **Scope:** Read-only inspection of `Ceoloo/aion-core`, `Ceoloo/aion-data`, and `Ceoloo/aion-runtime` default-branch trees and source files.
- **Result:** Inventory completed at repository-source level. No application code, dependency pins, migrations, credentials, infrastructure, or runtime configuration changed.

## 1. Exact repository baselines inspected

| Repository | Inspected `main` HEAD | Role confirmed |
|---|---|---|
| [aion-core](https://github.com/Ceoloo/aion-core) | `2e9482cf24a6bff1841feeea297890e830335a01` | Vendor/database-agnostic control-plane contracts, policy, orchestration and capability routing |
| [aion-data](https://github.com/Ceoloo/aion-data) | `7bc5e8a625b424b6cb23a3356f688c427affb0c4` | Canonical PostgreSQL schema, migrations, durable repositories and evidence |
| [aion-runtime](https://github.com/Ceoloo/aion-runtime) | `24fd93a21552c204d17a69a130ab74a7231bf295` | Composition root and sole HTTP Execution Gateway; authenticated ingress and adapter dispatch |

Runtime `scripts/setup-deps.mjs` pins Core and Data to the same exact SHAs shown above and pins Sentinel to `b2ff8d26e0a0c2ed3265bb72440f346fc15d80b7`. Do not implement against an unpinned or independently forked contract copy. Runtime's serving dependency pins must remain unchanged during this inventory.

## 2. AION Core — existing canonical contracts

Primary source files:

- [Capability](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/capability.ts)
- [ServiceDefinition / ServiceKey](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/service.ts)
- [Service Catalog](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/service-catalog.ts)
- [Tool](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/tool.ts)
- [Command](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/command.ts)
- [ExecutionScope / AuthorizationRequest](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/scope.ts)
- [DelegatedAuthority](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/authority.ts)
- [AutonomyGrant](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/autonomy-grant.ts)
- [ApprovalRequest](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/approval.ts)
- [Provenance](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/provenance.ts)
- [AgentSecurityEvidence](https://github.com/Ceoloo/aion-core/blob/main/src/contracts/agent-security-evidence.ts)
- [Execution / Result / Event / Run / Mission](https://github.com/Ceoloo/aion-core/tree/main/src/contracts)
- [Core ports](https://github.com/Ceoloo/aion-core/tree/main/src/ports)

### Reuse — do not recreate

1. **Capability identity:** `Capability` is a branded, dotted lower-case taxonomy path. It is intentionally unversioned.
2. **Versioned invocable service:** `ServiceKey` is `name@version`; `ServiceDefinition` already carries capability, owner, input/output schema references, required permissions, agent compatibility, tools, risk, approval requirement, evaluation refs, consumers, workflow and lifecycle status.
3. **Policy and authority:** Actor permissions/forbidden capabilities, risk ceilings, action tiers, delegated authority, tenant scope, provenance, approval and autonomy grant are already represented.
4. **Execution and evidence:** Command, Mission, Run, Execution Object, Result, Event, Outcome and AgentSecurityEvidence provide canonical intent, lineage, normalized result and audit/evaluation primitives.
5. **Adapter seam:** Core already has capability-based execution adapters/registry and ports. AAF must be an adapter/service composition over these primitives, not a second orchestrator.

### Important limitation

The existing Core contracts do **not** define an AAF-specific application connection or adapter manifest. `ServiceDefinition` is the nearest canonical capability/service manifest, but it does not by itself express an external application installation, immutable adapter build digest, connection-specific scopes, data-classification/egress contract, credential reference, cancellation/uncertain-effect semantics, or conformance attestation. Any proposed additive manifest must be narrowly scoped and mapped to existing `ServiceDefinition`, `Tool`, `Capability`, `ExecutionAdapter` and authority types; do not duplicate them.

Core's current Service Catalog already includes Mission 009 CRM services such as `crm.contact.read@1`, `crm.contact.search@1`, `crm.conversation.read@1`, `crm.message.draft@1`, and `crm.message.send@1`, as well as `revenue.outreach.generate@1`. The AAF proof should reuse compatible read/draft services where semantics fit. Do not add duplicate CRM read/draft capabilities merely to match RFC naming. `knowledge.search.v1` and `knowledge.read_note.v1` are not established as existing catalog services by this inventory.

## 3. AION Data — existing canonical persistence

Primary source files:

- [Data layer composition](https://github.com/Ceoloo/aion-data/blob/main/src/data-layer.ts)
- [Canonical schema overview](https://github.com/Ceoloo/aion-data/blob/main/docs/schema.md)
- [Connector binding design](https://github.com/Ceoloo/aion-data/blob/main/docs/architecture/connector-bindings.md)
- [Interoperability link design](https://github.com/Ceoloo/aion-data/blob/main/docs/architecture/interoperability-links.md)
- [Connector binding repository](https://github.com/Ceoloo/aion-data/blob/main/src/repositories/postgres-connector-binding-repository.ts)
- [Interoperability link repository](https://github.com/Ceoloo/aion-data/blob/main/src/repositories/postgres-interoperability-link-repository.ts)
- [Connector intent repository](https://github.com/Ceoloo/aion-data/blob/main/src/repositories/postgres-connector-intent-repository.ts)
- [Forge audit repository](https://github.com/Ceoloo/aion-data/blob/main/src/repositories/postgres-forge-audit-repository.ts)
- [Identity binding repository](https://github.com/Ceoloo/aion-data/blob/main/src/repositories/postgres-identity-binding-repository.ts)
- [Migration history](https://github.com/Ceoloo/aion-data/tree/main/migrations)

### Existing durable records and controls

| Existing record / migration | What it already owns | AAF implication |
|---|---|---|
| `actors`, `missions`, `runs`, `approvals`, `events`, `telemetry_records`, `outcomes` (0001) | Core lifecycle and durable evidence lineage | Reuse; do not create parallel mission/run/approval/audit tables |
| `executions` (0002) | Canonical execution object, actor/tenant/lineage | Link mission and artifact provenance to existing execution IDs |
| `services` (0003) | Durable Service Catalog | Reuse Core service identity and Data service repository |
| `evaluation_results` (0006) | Evaluation and quality evidence | Reuse for mission validation where compatible |
| `autonomy_grants` (0007) | Scoped, durable autonomy grants | Not an application connection grant; do not overload it |
| `external_side_effects` (0008; tenant/idempotency refinement 0027) | Idempotent external mutation ledger | Reuse for any later CRM write/send mission, not for internal draft storage |
| `aion_auth.principal_bindings` (0015; history 0024) | Operator-provisioned OIDC principal-to-actor identity mapping | Reuse for authenticated principal identity; not an app connection |
| `forge_audit_events` (0016; 0023 principal pattern correction) | Runtime-authenticated append-only Forge security evidence | Evidence pattern to study; not yet a generic AAF mission audit schema |
| `interoperability_links` (0017) | Immutable tenant/source/installation/external-reference → canonical run/execution correlation | Reuse only for external reference correlation, not adapter authority or execution state |
| `aion_auth.connector_bindings` (0018; version/history hardening 0022) | Read-only, operator-provisioned tenant/source/instance/principal/actor binding with permissions, capability allowlist, expiry, status and version | Strong admission precedent; current source enum is satellite-specific, not a generic application catalog |
| `connector_intent_receipts` (0019; append-only guards 0020) | Immutable inert intake receipts; receipt is explicitly not dispatch authority | Do not mistake connector intake for AAF execution |
| `revenue_sessions` (0009) | Opaque, revision-controlled product checkpoint payloads | Not a generic artifact store; avoid repurposing without a separate contract decision |

Data's app role and migration/provisioning separation, tenant RLS, explicit tenant predicates, immutable binding identity, monotonic binding versions and append-only history are important patterns to preserve.

### Data gaps / documentation drift

- No general-purpose AAF application/connection entity is present. Existing `connector_bindings` is a satellite admission record with a deliberately fixed source family (`paperclip`, `forge`, `herdr`, `action-engine`, `agent-os`); it is not an Obsidian/CRM connection registry.
- No generic business artifact/draft repository or schema was found. Existing execution results, outcomes, events, Forge audit, external-side-effect ledger and opaque `revenue_sessions` do not constitute a reusable human-review artifact contract.
- The current `docs/schema.md` describes migrations only through 0014 and its README summary describes 0001–0013, while the repository currently contains migrations 0015–0020, 0022–0025 and 0027. This is documentation drift that should be corrected in a separate scoped Data documentation change after the migration-lineage and reserved-number status is confirmed.
- Migration numbers 0021 and 0026 are absent from the inspected main migration directory. Do not allocate either number until the outstanding branch/PR reservations and lineage are checked. Migration files are immutable once applied; new schema work must be forward-only.

## 4. AION Runtime — existing ingress, admission and adapters

Primary source files:

- [Runtime Execution Gateway](https://github.com/Ceoloo/aion-runtime/blob/main/src/gateway.ts)
- [Runtime connector registry](https://github.com/Ceoloo/aion-runtime/blob/main/src/interop/connector-registry.ts)
- [Governed connector gateway](https://github.com/Ceoloo/aion-runtime/blob/main/src/interop/connector-gateway.ts)
- [Governed connector gateway candidate contract](https://github.com/Ceoloo/aion-runtime/blob/main/docs/architecture/governed-connector-gateway.md)
- [Runtime connector registry candidate contract](https://github.com/Ceoloo/aion-runtime/blob/main/docs/architecture/runtime-connector-registry.md)
- [Dispatch guard](https://github.com/Ceoloo/aion-runtime/blob/main/src/dispatch-guard.ts)
- [Authentication principal](https://github.com/Ceoloo/aion-runtime/blob/main/src/auth/types.ts)
- [CRM provider-neutral port](https://github.com/Ceoloo/aion-runtime/blob/main/src/adapters/crm/types.ts)
- [CRM provider selection](https://github.com/Ceoloo/aion-runtime/blob/main/docs/crm-provider-selection.md)

### Reuse — do not recreate

1. **Single gateway:** Runtime's existing HTTP Execution Gateway is the sole ingress for commands, approvals, services and executions. AAF adapters must be called from this process after authorization; no parallel AAF gateway.
2. **Identity:** Runtime authenticates a `Principal` and binds it to a durable Core Actor. Tenant access and roles are checked at the gateway. Sentinel is the OIDC verifier/boundary integration, not a second gateway.
3. **Per-dispatch authority:** Runtime's dispatch guard reloads the durable Actor and autonomy grant, checks revocation, tenant, registry completeness, action tier and current Core policy before dispatch. Catalog gates apply service approval requirements.
4. **Connector precedent:** UIF-002's `RuntimeConnectorRegistry` performs fresh admission using a Data connector binding, actor permissions/forbidden capabilities, tenant, principal kind, source/installation and capability allowlist. It is explicitly preflight, not an execution token.
5. **Connector intake:** UIF-003's `GovernedConnectorGateway` accepts only an external reference and capability and writes an inert receipt. It does not create a command, run, approval, provider call or job. It is not an AAF adapter dispatcher.
6. **CRM:** Runtime already has a provider-neutral `CrmBackend` port plus GHL and Twenty backend selection. Agents do not call provider APIs directly. CRM operations are dispatched under Runtime's identity, tenant, policy, risk, autonomy, approval and budget controls. GHL remains the default; Twenty cutover remains gated under CRM-001 / ADR-019.

### Runtime gaps / caveats

- No Obsidian/knowledge adapter was found in the inspected Runtime source tree.
- No AAF application-adapter manifest schema/qualification loader was found. UIF-002 connector bindings describe admission of satellite principals and allowed capabilities; they are not implementation manifests or app installations.
- The existing connector registry/gateway is scoped to a fixed set of internal satellite sources and its ingress is intentionally receipt-only. Extending it into a live app dispatcher would violate its documented candidate boundary unless a separate decision and full gates explicitly changed that.
- No cryptographically signed, per-operation AAF authorization envelope carrying all RFC fields (grant, execution, tenant, actor, mission, capability, connection, resource scope, input digest, purpose, policy version, issue/expiry, nonce, issuer/audience, signature) was identified in the inspected Core/Data/Runtime contracts. **AIO-169 (Governed Action Envelope V1) and AIO-170 (Capability Grants & Revocation V1) are active, incomplete security workstreams** and must be treated as the canonical design/implementation owners for signed envelope and grant semantics. Existing authority, autonomy grant, principal binding, connector binding, approval and dispatch checks are complementary but not equivalent. AAF must map to their accepted outputs rather than invent a second envelope or grant system.
- Existing CRM adapter supports reads and mutations. AAF-M001 must use only the read operations and an internal artifact path; it must not accidentally route through `crm.message.send`, CRM update, or another mutation service. Track the still-open provider-neutral contract in [AIO-143](https://linear.app/aion-empire/issue/AIO-143/p0-define-provider-neutral-crm-connector-contract-twenty-optional).
- CRM provider selection is already governed by CRM-001 / ADR-019. This inventory does not authorize a provider change; Twenty remains gated and GHL is the documented production default.

## 5. AAF contract coverage matrix

| AAF concern | Existing canonical owner / primitive | Coverage | Recommended treatment |
|---|---|---|---|
| Capability identity | Core `Capability` | Present | Reuse dotted taxonomy; no new capability type |
| Versioned invocable operation | Core `ServiceKey` + `ServiceDefinition`; Data `services` | Present | Extend only if missing manifest metadata is demonstrably needed |
| Actor / principal identity | Core `Actor`; Runtime `Principal`; Data principal bindings | Present | Reuse; never accept identity from adapter payload |
| Tenant / resource scope | Core `ExecutionScope`, actor tenant; Runtime tenant context; Data RLS | Present, must be applied at adapter boundary | Use trusted tenant and exact resource allowlist |
| Permission / risk / approval | Core policy, risk, approval, action tier; Runtime catalog gates | Present | Reuse existing decisions and human gate |
| Delegated authority / autonomy | Core `DelegatedAuthority` and `AutonomyGrant`; Data repository | Present, different semantics | Do not repurpose as an external app connection |
| Connection identity and scopes | Data connector binding | Partial | Existing binding is satellite-specific; decide if AAF needs a generalized app binding or a new narrowly scoped contract |
| Adapter implementation identity / digest | None identified | Missing | Add manifest metadata only after contract mapping; immutable artifact identity and provenance required |
| Adapter operation input/output schemas | Core schema refs on `ServiceDefinition` / `Tool` | Partial | Reuse refs; schema registry/storage authority not identified |
| Credential reference / rotation | Data stores no connector secret; Runtime provider adapters consume configuration | Partial / provider-specific | Keep secrets in approved credential broker; store opaque refs and rotation metadata only if canonical owner exists |
| Egress/data classification | Core/Data/Runtime existing policy and provenance pieces | Partial | Map to existing policy; no new policy engine |
| Retry / timeout / cancellation / idempotency | Runtime adapter-specific behavior; Data external side-effect ledger for external mutations | Partial | Define adapter contract semantics, reuse existing side-effect ledger where applicable |
| Durable app connection lifecycle | Data connector binding lifecycle (satellite) | Partial | No generic app installation/connection record |
| Source provenance | Core Provenance, Event, Execution and AgentSecurityEvidence | Present / needs composition | Reuse source references and evidence lineage; no generic artifact model found |
| Internal draft artifact | No generic Core/Data artifact contract found | Missing | Define narrow internal artifact contract and Data ownership only after examining product session/checkpoint options and artifact access needs |
| Audit/evidence | Core events + AgentSecurityEvidence; Data events/telemetry/Forge audit | Present / specialized | Compose canonical event/evidence records; avoid duplicate audit ledger |
| Revocation | Runtime fresh binding lookup + dispatch guard; Data versioned/revocable bindings | Present / partial | Recheck current authority immediately before each adapter operation; do not treat intake receipt as grant |
| Obsidian adapter | None identified | Missing | First knowledge adapter; read-only scoped vault boundary and path/symlink defenses |
| CRM adapter | Runtime CrmBackend + GHL/Twenty | Present for CRM operations | Reuse existing service and backend semantics; do not build another CRM client |

## 6. Key findings and design constraints

1. **AAF should not create a new generic connector registry as its first implementation.** Core already has capability/service identity; Data and Runtime already have a satellite connector admission and immutable receipt pattern. AAF should first model application adapter identity and operation conformance as metadata attached to/referenced by existing services, then prove the gap with a synthetic adapter.
2. **UIF-002/003 are not the AAF execution layer.** Their current semantics are satellite admission and inert intent receipt only. Reuse their security lessons and persistence patterns, not their names or routes as if they dispatch app operations.
3. **CRM is partially solved.** Use the existing CRM port and CRM-001 catalog services. The mission should not add a second CRM adapter abstraction. Existing CRM backend selection is not an AAF connection lifecycle.
4. **Obsidian and artifact persistence are the two clearest missing product-facing seams.** The first requires a narrowly scoped read-only knowledge adapter; the second requires a human-review artifact representation with tenant, mission/execution, provenance, status and access control. Do not repurpose `revenue_sessions` or the external side-effect ledger by assumption.
5. **Authorization-envelope design is a reconciliation task, not a greenfield contract.** Map the AAF request to existing Sentinel principal binding, Core delegated authority/autonomy, Runtime dispatch guard and AIO-169/AIO-170 contracts. The current connector binding is a preflight admission record, not a signed per-operation grant.
6. **No source code changes are justified yet.** The next implementation should begin with a compatibility mapping and small contract decision for the missing adapter manifest / app binding / artifact concepts. Avoid broad schema changes until the mock mission proves what must persist.

## 7. Recommended next engineering actions

1. Add a machine-readable crosswalk from RFC-001 concepts to exact existing Core/Data/Runtime types and fields, including AIO-169/AIO-170 and Sentinel integration.
2. Resolve whether AAF application connection admission can be represented as an extension of existing Data connector bindings without broadening satellite source semantics; if not, propose a separate application-connection record with explicit ownership and lifecycle.
3. Define the smallest adapter manifest as service metadata or a referenced, versioned contract. Required minimum: app family, adapter id/version/digest, capability/service key, input/output schema refs, scopes, data class, egress class, timeout/retry/idempotency semantics and conformance evidence.
4. Define a minimal internal draft artifact contract and storage ownership. Preserve Data's rule that persistence is canonical and policy stays in Core/Runtime.
5. Design Obsidian read-only adapter contract. Reuse Runtime's existing CRM backend for CRM reads.
6. Only then implement contract changes in Core/Data, followed by Runtime integration. No live application connection or production changes in this phase.

## 8. Verification boundary

This inventory is based on GitHub `main` source snapshots and repository documentation at the SHAs in §1. It is not a local build, typecheck, integration test, migration application, live database inspection, runtime deployment inspection, or proof that a candidate branch has been merged/activated. The inventory does not authorize any of those actions.

No code, schema, migration, dependency pin, environment, credential, IAM, deployment or provider setting was modified.
