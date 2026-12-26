# ADR-025: Persistent Cloud Foundation and Infrastructure Lifecycle Governance

- **Status:** Accepted (governance framework only; operational profile, provisioning and workload activation remain unauthorized)
- **Date:** 2026-12-26 (America/New_York)
- **Ratified:** 2026-12-26 (America/New_York), explicit Founder / CEO LOO decision following the documentation-only review merge in [Docs #122](https://github.com/Ceoloo/aion-docs/pull/122).
- **Decision Owner:** Founder / CEO LOO
- **Implementation Owner:** AION Infra, within the existing repository boundaries
- **Related:** [ADR-002](ADR-002-runtime-host-ownership.md), [ADR-005](ADR-005-runtime-identity-plane.md), [ADR-008](ADR-008-authority-and-provenance-primitives.md), [ADR-012](ADR-012-secure-execution-layer-v1.md), [ADR-016](ADR-016-sovereign-intelligence-doctrine.md), [ADR-018](ADR-018-restricted-external-gateway.md), [ADR-021](ADR-021-sovereign-agent-platform-boundaries.md), [ADR-022](ADR-022-solo-founder-governance.md), [ADR-023](ADR-023-one-off-solo-staging-cost-target.md), [ADR-024](ADR-024-platform-capability-interoperability.md)

> **Framework ratified; operational activation denied.** The founder accepts
> the governance framework and authorizes fresh candidate preparation for review
> only. No provisioning, spending, operational policy/profile activation,
> credentials, IAM or platform settings changes, state migration, deployment,
> workload activation or production migration is authorized. Independent review
> and actual platform permission evidence for each consequential action remain
> required; this ratification does not attest that those reviews occurred.

## Context

AION needs a durable infrastructure foundation to support its governed operating
architecture across development, staging, production and sovereign/local compute.
Google Cloud is the intended initial cloud provider, not an exclusive or
permanent dependency. Local and private compute remain strategic under ADR-016.
Cloud infrastructure must be justified by active missions and cannot become the
source of authority for the platform.

Standard staging and production remain protected environments. ADR-022 establishes
a narrow alternate reviewer-staffing path for one named isolated synthetic
staging profile. ADR-023 permits a private-packet-bound, one-off cost-target
design exception for a single strictly time-limited synthetic experiment. Neither
decision establishes a standing persistent foundation, a general cost exception
or a general relaxation of independent human controls.

An expiring experimental workload and the durable infrastructure that preserves
state, evidence and approved supporting services have different lifecycles.
Conflating them risks indefinite experiment costs, premature deletion of recovery
material, implicit workload authority and uncontrolled promotion to production.
AION needs a separately governed persistent foundation, not an expansion of the
existing synthetic exception. The existing synthetic foundation plan-only
candidate remains historical review evidence; it is not a persistent provisioning
plan and must not be repurposed or applied under this proposal.

## Decision

**Decision:** establish a governance framework for a separately reviewed lifecycle profile, provisionally
named `persistent-cloud-foundation-v1`, for explicitly authorized durable
infrastructure. It is distinct from temporary synthetic experiments, ordinary
protected staging and production. The name is a proposal, not a registered or
enabled profile.

A persistent resource may remain only while its approved inventory, purpose,
owner, recurring financial envelope, access and recovery controls, and periodic
lifecycle review remain valid. Persistence is not execution authority.
Acceptance of this architecture establishes a framework for future changes;
it does not authorize any specific cloud resource, expenditure, IAM binding,
workload or release. Candidate preparation and plan-only review may proceed
without cloud mutations; actual provisioning requires a fresh explicit decision. Each consequential change remains separately
authorized under existing policy and actual platform permissions.

### 1. Distinct infrastructure lifecycle classes

| Class | Lifecycle | Governance boundary |
| --- | --- | --- |
| Persistent foundation | Durable; periodic review and authorized retirement | Exact approved foundation inventory, recovery and recurring cost envelope |
| Isolated synthetic | Temporary; bounded expiry and cleanup | ADR-022 and, only where independently eligible, the single ADR-023 exception |
| Protected staging | Persistent or temporary as separately approved | Existing standard integration and independent human review controls |
| Production | Persistent service lifecycle or separately bounded changes | Existing production gates, live-data and customer controls |
| Sovereign / edge compute | Node-specific, governed capacity and work leases | Existing node eligibility, data sovereignty and explicit workload authorization |
| Legacy / transition | Inventoried and restricted until separately retired | No automatic import, trust, migration or reuse |

Unknown classifications, unowned resources and missing authority fail closed.
Reclassification is itself a reviewed change; an expiring synthetic resource is
not converted to persistent infrastructure by extending its window or changing a
label. A resource class is not a permission grant.

### 2. Environment and trust-boundary isolation

Define explicit environment boundaries and dependencies. Use separate cloud
projects or equivalent provider boundaries where required by isolation, billing,
risk, identity, network, state and resource ownership. Keep standard staging and
production distinct from synthetic experiments and preserve ADR-022/023 controls
for the existing synthetic environment. No conversion or migration is implied.

Do not share unrestricted credentials, networks, Terraform state or implicit
trust between environments. Shared durable services require separately documented
consumer identities, narrowly scoped access, data classification, network
boundaries, blast radius and independently verified isolation. Production,
customer or protected data and ordinary protected staging retain independent
human security/maintainer/operator controls and existing provider protections.

### 3. Ownership and integration boundaries

The six canonical repository boundaries and subordinate components established
by ADR-021 remain unchanged. Infrastructure lifecycle management must integrate
with them, not form a seventh canonical control or data plane.

| Component | Responsibility relevant to infrastructure |
| --- | --- |
| Infra | Environment definitions, IaC, provider deployment, lifecycle, operational recovery and infrastructure reconciliation |
| Core | Deterministic policy, authority, risk, approvals and shared governed contracts |
| Runtime | Sole governed ingress, adapter composition, scoped mediation and reconciliation of executions |
| Data | Durable canonical records, authorized operational evidence, lineage and audit |
| Sentinel / Security | Identity verification, security signals and trust-boundary evidence; credential governance within existing ownership |
| Compute | Resource eligibility, admission, reservations, fenced leases and node veto |
| Agent OS | Scoped execution harnesses and coordination under existing contracts |
| Software Factory / Forge | Reviewed proposals, artifacts, qualification and test evidence; no autonomous approval or deployment |
| Command Center / Products | Authorized projections, control requests and human approval surfaces through Runtime |
| IAN | Scoped operator assistance, recommendations and proposed actions; no independent authority |

Discovery, planning, recommendations, resource admission and successful tests
do not confer authority. Preserve dependency direction, authenticated interfaces
and the existing canonical systems of record. A provider receipt is not a
verified canonical outcome. No component can approve or broaden its own scope.

### 4. Provider portability and replaceability

Apply ADR-024 to infrastructure: define capability behavior, versioned contracts,
qualified adapters and reviewed bindings. Provider-specific settings and SDKs
remain at the appropriate owned implementation boundary. Infra owns Terraform
configuration and deployment; Core does not acquire provider or database
dependencies.

Google Cloud is a candidate initial implementation, not a vendor mandate.
Qualify any substitution against actual semantics, identity, permissions,
network/data boundaries, cost, state/export, recovery, cancellation and uncertain
effect reconciliation. A failure in one backend must not silently route a
mutation or protected data to another provider. A new or materially changed
binding requires existing qualification and authorization.

### 5. Identity and access lifecycle

Distinguish human, automation and workload identities; record owner, purpose,
environment, exact permissions, trust boundary, lifecycle, revocation and
credential reference. Prefer least privilege, scoped short-lived credentials and
separate duties; automation must not inherit the founder's human authority.
Separate planning, provisioning, application operation, database migration,
evidence access and cleanup permissions as justified by the risk.

No new account, service identity, role, credential, federation, IAM policy or
permission is authorized by this ADR. Existing platform protections and actual
permission checks remain mandatory; missing, stale, revoked or unverifiable
authority is a deny.

### 6. Financial governance for persistent infrastructure

Before authorization, a private recurring financial envelope must bind the exact
inventory, owner, currency, charge categories, current pricing, expected and
adverse-usage forecasts, storage growth/retention, logs, network and residual
charges, quotas and enforceable resource limits, cost-monitoring coverage and
actual scope of existing budgets or spending controls. Record the review cadence,
escalation, response/containment and authorized decommissioning responsibility.
Accept recurring and residual cost exposure explicitly, rather than inferring
a recurring commitment from a one-off design or plan.

Budget alerts are not guaranteed spending ceilings; a service-scoped control is
not proof of a global limit. Where policy requires an enforceable ceiling, a
budget notification is insufficient. Unbounded exposure, unknown material charge
categories, missing ownership or absent required controls block authorization.
Any alternative cost regime requires separate reviewed and accepted policy with
explicit human risk acceptance and enforceable safeguards where required.
ADR-023's one-off exception is not available for this persistent profile.

Preserve existing budgets, APIs and billing controls unless a separate exact
change is authorized. Do not publish project/account identifiers, private
financial limits or internal planning artifacts in this public repository.

### 7. Persistent infrastructure resource lifecycle

Every future authorized persistent resource must have a private, durable record
of its stable identifier, classification, owner, approved purpose and immutable
definition, environment/binding, recurring envelope, access and recovery
controls, retention, review due date, observed state, drift and decommissioning
conditions.

Periodically reconcile the approved inventory with observed resources and
continued eligibility. Missing ownership, overdue/expired review, unauthorized
drift, incident or uncontrolled costs require escalation, halt of unauthorized
new activity and scoped containment or a fresh human decision. Do not
automatically destroy persistent state because a temporary workload expires.
Destructive cleanup, retention changes and retirement require their own
risk-appropriate authorization, recovery and evidence.

### 8. Temporary workload lifecycle

Temporary experiments specify an exact approved inventory, owner/operator,
start, expiry, enforceable resource/cost/network envelope, failure triggers,
cleanup permissions and evidence. Where required by existing policy, pre-arm
independently authorized automatic teardown before creation; it must survive the
initiator or CI session stopping. Scope cleanup to the exact authorized inventory;
no broad deletion, unrelated resource changes, persistent-state deletion or
blind retries. Verify residual resources, access, charges and retained evidence;
escalate uncertain cleanup and reconcile before a repeat attempt.

ADR-022 and ADR-023 retain their existing named-profile, hard limits,
independent teardown, reviewer and authorization conditions. No time extension,
rerun or second use is inferred.

### 9. Authorization and execution lifecycle

The following is a proposed conceptual lifecycle, not a new accepted schema,
status enumeration, approval engine or grant:

```
PROPOSED -> QUALIFIED -> REVIEWED -> AUTHORIZED
    -> EXECUTING -> VERIFYING -> VERIFIED
```

Explicit non-success or terminal states include DENIED, EXPIRED, REVOKED,
FAILED, RECONCILIATION_REQUIRED, ROLLBACK_REQUIRED and DECOMMISSIONED.
Preserve existing Core/Runtime contracts; map any future lifecycle representation
through their owners.

Bind an actual human decision, when required, to the exact change, environment,
immutable source/artifact/plan, permitted actions and identity, financial
envelope, execution window, rollback/recovery scope, evidence and verified
platform permissions. Material changes, expiry or revocation invalidate the
prior decision. Recheck authority before consequential dispatch. A plan,
checksum, policy reference, recommendation, conformance test, green CI or
draft/accepted ADR does not by itself authorize execution. Unknown effects
require reconciliation, not automatic replay, fallback or changed idempotency
keys. Apply [human gates](../governance/human-gates.md) and
[change management](../governance/change-management.md).

### 10. State, evidence and recovery

Treat Terraform state, plans, operational evidence, configuration and recovery
material as sensitive. Require appropriately private storage, access prevention,
scoped access, versioning, agreed retention/recovery and tested restoration
appropriate to each resource class. Retain evidence of exact definitions,
reviewed plans, actual human decisions, actor identity, observed effects,
verification and recovery or uncertainty. Protect credentials and identifiers;
publish only appropriately sanitized summaries.

Infra owns the technical Terraform state and infrastructure recovery process.
Data remains the canonical owner of platform records, evidence and audit; state
files and provider logs do not replace canonical records. Hashes identify bytes,
not authenticated approval or provenance. Backend initialization/migration,
state moves/imports, credential changes, publication, restore and deletion are
separately governed actions. A proposed foundation bucket is not authorization
to migrate remote state into it.

### 11. Lifecycle management capability

A future infrastructure lifecycle capability may compose inventory, drift and
observed-state reconciliation, cost/quota visibility, expiry, cleanup readiness,
health, recovery and escalation evidence. Reuse Core policy/authority, Runtime
mediation, Sentinel verification and Data records; Infra owns infrastructure
operations. Do not introduce competing canonical registries, policy engines,
schedulers or privileged execution paths.

Start with authorized read-only observation and deterministic offline fixtures.
A mutating operation requires a separately reviewed stable capability/contract,
qualified adapter/binding, scoped identity, tested failure and reconciliation
semantics, applicable human gate, and verified execution authorization. This
proposal does not register an invocable capability or enable a controller.

### 12. Command Center and IAN

The Command Center may eventually present authorized environment inventory,
classification, health, cost and scope, plan summaries, approvals, identity
and security signals, backup/restore posture, drift and reconciliation, and
local/cloud Compute eligibility. Use scoped canonical projections and governed
Runtime requests. Do not place privileged cloud credentials in the browser
or implement direct provider writes or an alternative approval authority.

IAN may explain observations, recommend actions and prepare scoped packets.
Human approval and actual execution remain distinct. Agents, UI dashboards and
provider acknowledgements cannot substitute for review or verification.

### 13. Bootstrap and migration

A future bootstrap may use a reviewed bounded manual operator path when the full
AION platform is unavailable, with explicit scope, immutable artifacts, verified
human identity/permissions, named owner, evidence, recovery and a bounded
transition to governed operation. This is not a permanent privileged escape
hatch. Verify source and destination state and recovery readiness before any
separately authorized backend migration.

Production migration requires independent qualification of inventory, data
ownership, backups/restores, compatible artifacts and migrations, identity,
trust boundaries and rollback. Legacy systems remain restricted and inventoried
until separately authorized migration or retirement; do not silently assume
legacy credentials, workloads, data or production authority.

### 14. Acceptance evidence and independent gates

Any future implementation/provisioning review must record, as applicable:

- Exact resource inventory, lifecycle classes, owner, immutable configuration,
  provider/tool versions and independently verified plan; no unintended changes.
- Verified isolation, classified data scope, least-privilege identities and
  access, actual platform permissions/protections, positive and negative
  authorization/revocation tests.
- Current prices, adverse-usage and retention forecasts, recurring/residual
  exposure and enforceable limits where required; owner and response procedures.
- State and evidence integrity, tested restore/recovery and drift/uncertain
  effect reconciliation; temporary expiry and exact cleanup evidence where relevant.
- Independent technical and security review, required independent human
  decisions/maintainer/operator readiness, exact authorization binding, recorded
  verification and rollback scope.
- Provider substitution/exit boundary and material-change review; observed
  outcomes after each separately authorized change.

ADR-022's alternate reviewer-staffing exception is not extended to persistent
foundation, protected ordinary staging or production. AI reviews and tests are
evidence; no human signature or platform approval may be simulated. If required
independent humans or platform protections are unavailable, the action remains
blocked. Qualification is not approval, and neither is an accepted architecture
decision a release.

## Alternatives Considered

- **Reuse ADR-023 for a persistent foundation:** rejected; the exception is a
  single private time-bound experiment, not indefinite financial authority.
- **One unrestricted project for every environment:** rejected; conflates
  identity, lifecycle, data, network, billing and blast radius.
- **Agent-direct provisioning:** rejected; improperly combines planning,
  execution and approval, bypassing current authority and evidence.
- **A competing infrastructure control plane:** rejected; duplicates existing
  canonical ownership, policy and reconciliation.
- **A separately governed provider-portable durable foundation (proposed):**
  retain architectural continuity while separating persistent resources,
  temporary workload expiry, financing, evidence and execution authority.

## Consequences

### Positive

- Durable state, evidence and recovery can be governed independently of workload
  expiry; environment boundaries and ownership become explicit.
- Cost visibility, identity, inventory and recovery accountability apply to
  persistent resources throughout their lifecycle.
- Provider and compute replacement remains possible behind qualified contracts
  without shifting the canonical authority or data ownership.
- Future infrastructure automation can be introduced incrementally and governed
  without bypassing existing approval conditions.

### Negative

- Recurring cost, review cadence and retention impose operational overhead;
  isolation and independent reviews may delay rollout (including when no
  independent human reviewer is available).
- Resource taxonomy, state protection, IAM, drift detection and reconciliation
  need meaningful engineering and recovery testing.
- Provider-specific semantics and differing financial controls constrain
  portability. Neither a budget notification nor a successful plan guarantees
  the eventual cost or outcome.

## Implementation Notes

### Incremental review and implementation order (not activation authorization)

| Phase | Candidate scope / review boundary |
| --- | --- |
| P0 | Framework ratified by the founder; resolve remaining implementation questions before any operational profile activation. |
| P1 | Private inventory, lifecycle classes and environment separation. |
| P2 | Recurring financial envelope, identity, isolation and access design. |
| P3 | Independent review of new, exactly scoped Terraform candidate and negative cases. |
| P4 | Separately authorized minimal manual foundation bootstrap only after required human gates. |
| P5 | Separately qualify and authorize state/recovery/evidence lifecycle. |
| P6 | Read-only lifecycle inventory/reconciliation through existing owners. |
| P7 | Sentinel verification and reviewed scoped identities. |
| P8 | Separately authorized Data and Runtime integration/qualification. |
| P9 | Compute, Agent OS and Software Factory interoperability under ADR-024. |
| P10 | Command Center infrastructure views and governed requests. |
| P11 | Protected staging and separate independent production qualification/release. |

All phases require their applicable review and authorization. No phase is
activated by listing it; existing release pins, permissions, APIs, budgets,
infrastructure and workloads remain unchanged. Prior synthetic plan evidence
does not qualify a fresh persistent foundation. A new exact candidate and
evidence packet would need to be prepared and independently reviewed under
this accepted framework, before any provisioning authorization.

## Follow-up Decisions

The implementation review must resolve the exact persistent profile eligibility and
inventory, environment/identity separation, recurring cost envelope and
monitoring controls, state/retention and recovery policy, owner and review
cadence, enforcement and read-only observation contracts, and independent human
approval procedure. Provider-specific topology, identifiers, configuration,
exact costs and approval artifacts belong in authorized private evidence.
No new schema, service, grant format, provider binding, deployment target,
credential or financial commitment is accepted here.

### Preservation of prior decisions and release gates

- ADR-022 remains unchanged and confined to its named isolated synthetic profile.
- ADR-023 remains unchanged and confined to its one-off private experiment
  design exception; it authorizes no paid creation or spend.
- ADR-024 remains unchanged: qualified interoperability, independent selection,
  canonical ownership, effect reconciliation and governed substitution.
- Existing protected staging/production, customer/protected data, sovereignty,
  identity, security, release and independent human controls remain in force.
  G0, GE-001, CRM-001 Gates A–D, AIO-121–124, serving and rollback identity,
  canonical release locks and actual platform permissions remain independently
  required wherever applicable. Historical decisions and evidence retain their
  scope; no historical plan or synthetic qualification is promoted.

### Authorization

```
POLICY_FRAMEWORK_ACCEPTED=true
PLAN_ONLY_PREPARATION_AUTHORIZED=true
POLICY_ACTIVATION_AUTHORIZED=false
PROVISIONING_AUTHORIZED=false
SPENDING_AUTHORIZED=false
IAM_CHANGES_AUTHORIZED=false
WORKLOAD_ACTIVATION_AUTHORIZED=false
PRODUCTION_MIGRATION_AUTHORIZED=false
```

The Founder / CEO LOO explicitly accepts this governance framework and directs
fresh candidate preparation and plan-only review. Docs #122 recorded the
Proposed text, not a prior policy acceptance; this ratification is the separate
human policy disposition. No independent technical/security review evidence is
asserted by this record. The named profile remains unregistered and disabled;
its concrete eligibility, enforcement and financial envelope require separate
review and authorization. A plan or accepted ADR is not execution authority.
No provisioning, expenditure, operational policy/profile activation, credential,
cloud/platform settings, workload or production change is authorized.
