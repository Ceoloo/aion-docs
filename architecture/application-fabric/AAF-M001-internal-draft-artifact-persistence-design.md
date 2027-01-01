# AAF-M001 — Internal Draft Artifact Persistence Design

- **Status:** Proposed for independent AION Data review
- **Related:** AIO-177, AIO-169, AIO-170, AAF RFC-001, AAF-M001
- **Owner:** AION Data (persistence/schema); Core (service semantics); Runtime (only write gateway); Sentinel (identity binding)
- **Decision class:** Design-only; not a migration or implementation authorization
- **Review date:** 2027-01-01

## 1. Decision

Create a dedicated, tenant-scoped, versioned artifact repository for internal generated drafts. Do not repurpose `revenue_sessions`, `outcomes`, `results`, `external_side_effects`, or append-only `events` as the content store.

Data owns durable artifact identity, immutable content versions, tenant isolation, idempotency, retention and database integrity. Runtime is the only service boundary allowed to create or transition artifacts. Core owns the service/capability/policy semantics. Adapters return normalized inputs and source references; they do not write the artifact repository.

AAF-M001 creates one internal draft and leaves it pending human review. It does not send, publish, mutate CRM, or perform an external side effect.

## 2. Existing contracts and why they are insufficient

| Existing record | Existing responsibility | Why not reuse as draft store |
|---|---|---|
| `revenue_sessions` | Opaque product-owned checkpoint/final-record payload | Product-specific opaque state; no tenant_id in the reviewed schema description; no artifact versioning or human-review lifecycle. |
| Core `Result` / Data `outcomes` | Execution output and realized business outcome | Result/outcome semantics are not durable content/artifact lifecycle. |
| Data `events` | Append-only facts and audit trace | Event payloads should not become mutable business document storage. |
| Data `external_side_effects` | Idempotent third-party mutations | A draft that has not been sent is not an external side effect; using this ledger would falsely imply a provider mutation. |
| Data `evaluation_results` | Evaluation evidence | Validation evidence references the artifact; it is not the artifact. |

## 3. Proposed logical model

### 3.1 `artifacts` — stable identity and current lifecycle

| Field | Type / constraint | Purpose |
|---|---|---|
| `artifact_id` | text PK, opaque canonical ID | Stable artifact identity; minted by Data using established ID conventions or an approved Core ID type. |
| `tenant_id` | text NOT NULL | Mandatory tenant partition and RLS key. |
| `artifact_type` | text NOT NULL, CHECK / registered enum | e.g. `internal_draft`; no open-ended arbitrary type at the DB boundary. |
| `status` | text NOT NULL, CHECK | `pending_human_review`, `approved`, `rejected`, `superseded`, `archived`. |
| `current_version` | integer NOT NULL, positive | Pointer to the current immutable version. |
| `mission_id` | text NOT NULL | Core Mission reference; tenant checked at write. |
| `execution_id` | text NOT NULL | Core Execution reference; tenant checked at write. |
| `created_by_actor_id` | text NOT NULL | Canonical actor identity from Runtime-authenticated context. |
| `created_at`, `updated_at` | timestamptz NOT NULL | Database audit times. |
| `reviewed_by_actor_id` | text NULL | Human reviewer only, set on decision. |
| `reviewed_at` | timestamptz NULL | Decision time. |
| `review_reason_code` | text NULL | Stable, bounded decision reason; no unbounded sensitive notes. |
| `metadata` | jsonb NOT NULL DEFAULT '{}' | Small non-authoritative display metadata only; never secrets or policy. |

Constraints:
- composite uniqueness `(tenant_id, artifact_id)` to support tenant-safe composite FKs;
- `current_version > 0`;
- coherent review state: pending has no reviewer/time; approved/rejected requires reviewer/time; superseded/archived preserve historical reviewer fields;
- artifact type/status CHECKs mirror Core contract enums and are covered by enum drift tests;
- tenant, mission, execution and actor references must be verified by Data/Runtime. Where existing tables do not expose a compatible composite tenant key, enforce with transactional repository checks rather than introducing unsafe FK shortcuts.

### 3.2 `artifact_versions` — immutable content and provenance

| Field | Type / constraint | Purpose |
|---|---|---|
| `artifact_id`, `tenant_id` | NOT NULL, composite FK to artifacts | Enforce tenant-consistent parent. |
| `version` | integer NOT NULL, positive | Version number; PK with artifact_id. |
| `content_type` | text NOT NULL, bounded allow-list | e.g. `text/markdown`, `text/plain`; validate on write. |
| `content_inline` | text NULL | Small content only; explicit byte limit. |
| `content_object_ref` | text NULL | Opaque encrypted object-store reference for larger content. |
| `content_sha256` | char(64) NOT NULL | Integrity digest over canonical content bytes. |
| `source_refs` | jsonb NOT NULL DEFAULT '[]' | Bounded normalized source identifiers, source hashes and minimal locators. |
| `provenance_refs` | jsonb NOT NULL DEFAULT '[]' | References to Core Provenance / Data event/evidence IDs. |
| `validation_refs` | jsonb NOT NULL DEFAULT '[]' | References to Data evaluation_results and findings. |
| `service_key` | text NOT NULL | Exact Core ServiceKey used to create draft. |
| `adapter_manifest_digest` | text NULL | Immutable adapter manifest/artifact digest where applicable. |
| `model_ref` | text NULL | Model/provider identity reference, not credentials. |
| `input_digest` | char(64) NOT NULL | Canonical digest of normalized mission inputs and source set. |
| `created_by_actor_id` | text NOT NULL | Actor that created this version. |
| `created_at` | timestamptz NOT NULL | Version creation time. |

Constraints:
- primary key `(artifact_id, version)`;
- exactly one of `content_inline` and `content_object_ref` is present;
- immutable rows: no UPDATE/DELETE application path; correction creates next version and changes parent pointer transactionally;
- content digest is verified before commit and on retrieval where practical;
- source/provenance/validation JSON is size-limited and schema-validated by Core/Runtime;
- object references are opaque and must be tenant-bound; no public object URLs.

### 3.3 `artifact_status_history` — append-only human review evidence

| Field | Type / constraint | Purpose |
|---|---|---|
| `status_event_id` | text PK | Unique status transition event. |
| `artifact_id`, `tenant_id` | NOT NULL, composite FK | Tenant-bound artifact. |
| `from_status`, `to_status` | text NOT NULL, CHECK | Explicit transition. |
| `actor_id` | text NOT NULL | Authenticated reviewer/operator actor. |
| `reason_code` | text NULL | Bounded reason code. |
| `execution_id` | text NULL | Runtime transition execution, if transition is executed via Runtime. |
| `occurred_at` | timestamptz NOT NULL | Event time. |

No direct user/adapter SQL. Runtime checks actor, tenant, current status and required approval, then Data performs a compare-and-set transition and inserts history in one transaction. A repeated identical request is idempotent; a stale current version/status returns conflict, not silent overwrite.

## 4. Idempotency and concurrency

For draft creation, use an explicit `idempotency_key` with a unique scope over `tenant_id + mission_id + execution_id + service_key + input_digest` (exact key format is a Core/Runtime contract decision). Persist the request digest and the resulting artifact ID atomically.

Rules:
1. Same tenant/scope/key and same input digest returns the original artifact/version.
2. Same key with a different input digest returns conflict.
3. Concurrent creates serialize through a unique constraint; no check-then-insert race.
4. Version creation locks the artifact row, checks expected current version, inserts version N+1 and advances current_version in one transaction.
5. Human review transition uses compare-and-set on current status/version and records one status event.
6. Unknown commit result is reconciled by idempotency key; never blindly create another artifact.

Do not reuse the external side-effect idempotency ledger: artifact creation is an internal Data transaction, not a provider mutation.

## 5. Tenant isolation and security

- Every table has mandatory `tenant_id`; all PK/FK and unique constraints include tenant where appropriate.
- Enable RLS and use a request-scoped trusted tenant context. Missing/empty tenant context returns no rows and rejects writes.
- **Important existing limitation:** Data migration 0010 describes an RLS scaffold and explicitly says FORCE RLS is deferred until Runtime tenant GUC wiring is proven. Data must not claim effective RLS from table policy creation alone. Before accepting artifact persistence, verify the production app role, transaction-local tenant setting, pool reset behavior, FORCE RLS, table ownership/bypass roles and cross-tenant negative tests.
- Repository methods must include explicit `tenant_id` predicates even with RLS.
- Runtime derives tenant and actor from authenticated principal binding; caller/adapter-supplied tenant or actor values are untrusted.
- Data checks mission/execution tenant coherence in the same transaction.
- Encrypt content at rest; for larger or sensitive content use a private object store with envelope encryption, opaque reference, content digest and tenant-scoped access. No public URLs.
- Never persist credentials, bearer tokens, refresh tokens, secret values, or unnecessary personal data.
- Content must pass classification, redaction, size, malware/content safety and retention checks before durable storage.
- Access logs and status changes are evidence; content should not be copied into general telemetry.

## 6. Human-review lifecycle

Allowed transitions:

| From | To | Required authority |
|---|---|---|
| pending_human_review | approved | Authenticated human reviewer with artifact-review permission; approval bound to artifact ID + current version. |
| pending_human_review | rejected | Same human review authority. |
| pending_human_review | superseded | Runtime system transition only when a replacement version/artifact is committed under policy; preserve prior content. |
| approved | superseded | Newer version or replacement only; do not silently edit approved content. |
| rejected | pending_human_review | Explicit resubmission creates a new immutable version and records a new transition; never erase rejection history. |
| approved / rejected / superseded | archived | Retention/records policy action, separately authorized and evidenced. |

No automatic approval. Agent/adapter cannot approve its own draft. An approval is specific to exact artifact ID and content version/digest; any changed content invalidates that approval. For AAF-M001, only `pending_human_review` is reachable; no outbound delivery capability is invoked.

## 7. Retention, deletion and legal hold

- Retention period is policy-defined by artifact type/data classification; no default duration should be guessed in migration.
- Version and status history are retained together for the required audit period.
- Hard delete is not an ordinary application operation. Retention expiry uses a separately authorized Data lifecycle job with tombstone/evidence and object-store cleanup.
- Legal hold blocks purge; object-store and DB retention must reconcile.
- Deletion of encrypted content requires coordinated removal of object and key material where applicable; preserve non-content audit evidence only where policy permits.
- Backups and restore procedures must preserve version/hash integrity and tenant isolation.

## 8. Runtime/Core service contract

Proposed service semantics (names subject to catalog reconciliation; do not duplicate existing entries):
- `artifact.draft.create@1` — create one immutable draft version and pending review record;
- `artifact.draft.read@1` — read artifact metadata/content for authorized tenant actors;
- `artifact.draft.review@1` — approve/reject exact version through Runtime human-review flow.

These are candidate names, not claims that matching services do not already exist. Before registering, inspect Core service catalog and reuse existing canonical ServiceKeys where possible.

Runtime responsibilities:
- authenticated actor/tenant derivation;
- Core policy, exact capability, risk and approval evaluation;
- accepted AIO-169 signed operation envelope and AIO-170 grant checks once those schemas are ratified;
- source-grounded input validation, output validation and redaction;
- call Data artifact repository only after authorization;
- evidence event/result references and response state;
- never invoke a send/publish/CRM-write operation in AAF-M001.

Data responsibilities:
- transaction, schema constraints, immutable versioning, tenant RLS, idempotency, status CAS, retention metadata, integrity and repository interface;
- no business policy, model invocation, adapter dispatch or external provider action.

## 9. API/repository interface proposal

Language-neutral port:

```ts
interface ArtifactRepository {
  createDraft(input: {
    tenantId: string; missionId: string; executionId: string;
    actorId: string; serviceKey: string; inputDigest: string;
    idempotencyKey: string; contentType: string;
    content: string | { objectRef: string };
    contentSha256: string; sourceRefs: SourceRef[];
    provenanceRefs: string[]; validationRefs: string[];
    adapterManifestDigest?: string; modelRef?: string;
  }): Promise<{ artifactId: string; version: number; status: "pending_human_review" }>;

  get(input: {
    tenantId: string; artifactId: string; version?: number;
  }): Promise<ArtifactRecord | null>;

  transitionReview(input: {
    tenantId: string; artifactId: string; expectedVersion: number;
    expectedStatus: "pending_human_review";
    actorId: string; decision: "approved" | "rejected";
    reasonCode?: string; executionId?: string;
  }): Promise<ArtifactRecord>;
}
```

This is an interface sketch for review, not a new Core contract approved for implementation. The Data repository must derive tenant from trusted Runtime transaction context as an additional guard, not rely only on input arguments.

## 10. Data review checklist

- [ ] Confirm canonical ID strategy and FK compatibility with Core Mission/Execution/Actor IDs.
- [ ] Confirm whether mission/execution tables can enforce tenant-coherent composite FKs or need transaction-level checks.
- [ ] Confirm inline content size threshold and encrypted object-store boundary.
- [ ] Confirm content hashing canonicalization and supported content types.
- [ ] Confirm artifact type/status enums and Core/Data enum drift tests.
- [ ] Review uniqueness and race behavior for idempotent creation.
- [ ] Review immutable version insert and current-version CAS.
- [ ] Review review-state transition matrix and append-only status history.
- [ ] Verify tenant RLS is actually enforced for the app role; migration 0010 is currently documented as scaffold, not proof.
- [ ] Add cross-tenant read/write tests, pool-tenant reset tests, wrong-actor and self-approval tests.
- [ ] Define retention, legal hold, backup/restore and object cleanup before migration.
- [ ] Reconcile migration lineage/reservations before selecting a migration number; do not assume absent 0021/0026 are free.
- [ ] Reconcile exact Core service keys before catalog changes.
- [ ] Confirm no use of `revenue_sessions` or `external_side_effects`.

## 11. Non-goals and authorization boundary

This design does not authorize:
- a migration or schema change;
- Data repository implementation;
- new API routes or service catalog registrations;
- application credentials, connections or provider calls;
- external CRM writes, email sends or publishing;
- production deployment or activation;
- changing existing Data RLS posture or role grants.

The next valid step is independent Data architecture review and explicit acceptance of the schema/retention/security decisions. Only after that should a separate implementation authorization be requested.
