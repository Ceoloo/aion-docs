# ADR-015: Workspace Product Module Contract; Creative OS as the First Module

- **Status:** Proposed, except the [built-in apps amendment](#amendment-2026-12-26-built-in-apps), which is Accepted
- **Date:** 2026-10-15; built-in apps amendment accepted 2026-12-26
- **Decision Owners:** CEO LOO (accountable); Architect (review)
- **Related:** [ADR-002](ADR-002-runtime-host-ownership.md),
  [ADR-004](ADR-004-aion-desks-repo-ownership.md),
  [ADR-005](ADR-005-runtime-identity-plane.md),
  [ADR-007](ADR-007-observe-assist-execute-tiers.md),
  [ADR-013](ADR-013-command-center-configuration-authority.md),
  [ADR-014](ADR-014-outcome-based-systems-engineering.md),
  [`../architecture/product-module-contract.md`](../architecture/product-module-contract.md),
  [`../repositories/aion-creative-os.md`](../repositories/aion-creative-os.md),
  [`../roadmap/aion-build-map-creative-os.md`](../roadmap/aion-build-map-creative-os.md)

## Context

The AION Workspace (`aion-command-center`, the Web Desktop shell) is becoming
the surface where AION operators and clients run governed business work. Its
app registry already distinguishes `native_workspace`, `remote_module`,
`external_shortcut` and `local_native` apps, and the dashboard blueprint lists
"product satellites" (Wealth OS, Music Label OS, Creative OS, Desks, Growth
Funnel) to be integrated **"by module contract, not by copying product logic."**
No such contract exists yet.

The first candidate module is **Creative OS**, built in
[`Ceoloo/aion-creative-os-CVD`](https://github.com/Ceoloo/aion-creative-os-CVD):
a Next.js app, a Node media worker and its own Supabase project (Auth, Storage,
Postgres with RLS). Its Phase 1 (media intake with a leased, fenced job queue)
is implemented and tested locally; transcription, clip finding, approval and
rendering are later phases. Its own rules already require human approval bound
to an exact edit-plan revision/hash before rendering.

Facts that constrain the decision:

1. **Runtime is the sole execution, policy, approval and audit authority**
   ([ADR-002](ADR-002-runtime-host-ownership.md),
   [ADR-005](ADR-005-runtime-identity-plane.md)). Approvers are derived from the
   authenticated principal and must be registered human actors with the
   `approve` role in the request's tenant.
2. **AION Data excludes product entities.** "No CRM, sales, content, or portal
   tables"; products reach it through Runtime HTTP, not by importing
   `@aion/data`.
3. **External systems are reached through Runtime adapters** with backend
   policy, a fake backend for tests, production write eligibility and an
   external side-effect ledger (the GHL adapter is the reference).
4. **The precedent to avoid:** the AION-Sys revenue copilot runs its own
   Supabase schema and does not go through the Execution Gateway
   ([repositories/README.md](../repositories/README.md)). A product module with
   a parallel approval loop would repeat that.
5. **First external customer:** a client of AION's services (done-for-you),
   not self-serve signup. The client will approve outputs with **their own
   approver principal**.
6. **Current priority:** GE-001 certification and the Pilot-to-Revenue Program
   ([offers/aion-pilot-to-revenue-program.md](../offers/aion-pilot-to-revenue-program.md)).
   This ADR must not displace them.

## Decision

We will integrate Workspace product modules through one **Product Module
Contract** ([`architecture/product-module-contract.md`](../architecture/product-module-contract.md)),
and Creative OS will be the first module built against it.

1. **Repository status.** `aion-creative-os-CVD` is a **product-module
   satellite** outside the six canonical platform repositories, like
   `aion-desks` ([ADR-004](ADR-004-aion-desks-repo-ownership.md)) but
   Runtime-integrated. It owns creative product logic and product data only.
   It does not import `@aion/core` or `@aion/data` and does not host execution
   policy.
2. **Two systems of record, split by kind.** The module's store holds product
   data (for Creative OS: media, transcripts, edit plans, content captures,
   renders). AION Data, through Runtime, holds governance truth: missions,
   executions, approvals, side effects, outcomes, audit. Neither copies the
   other's canonical records; each stores the other's identifiers as
   references. **This amends** the earlier blanket ownership rule in
   [architecture/data-layer.md](../architecture/data-layer.md),
   [architecture/product-layer.md](../architecture/product-layer.md) and
   [governance/authority-model.md](../governance/authority-model.md) that placed
   every canonical business entity in `aion-data` / allowed products only
   projections. For **product-module satellites** under this contract, the
   module owns its product entities; platform business entities and all
   governance records remain in AION Data. One owner per entity still holds —
   the owner is the module for product rows, AION Data for governance.
3. **Governed actions go through Runtime.** Module capabilities are registered
   as Service Catalog entries (`serviceKey` `name@version`) with risk level and
   action tier. Runtime reaches the module through a **module adapter** that
   follows the GHL adapter pattern and records external side effects. The
   Workspace never calls module write APIs to perform governed actions
   directly.
4. **Approvals have two checks, one inbox.** Runtime owns the human gate,
   approver identity and audit. The module owns domain validity: the gate's
   proposal carries the module's revision id and content hash, and the module
   executes only when its persisted revision/hash **and** the Runtime approval
   id match. An edit after approval invalidates both. Approvals are decided in
   the Workspace Approvals app, never inside the module UI.
5. **Clients approve as themselves.** Each client approver gets a Runtime
   principal bound to a registered human actor with `approve`, scoped to the
   client's tenant ([ADR-005](ADR-005-runtime-identity-plane.md)). Operators do
   not approve on a client's behalf for client-gated actions.
6. **Tenancy.** Module data is scoped by the Runtime tenant id. The module
   never accepts tenant or actor identity from the browser. Workspace SSO
   assertions carry claims only from a **Runtime-authenticated** principal /
   durable actor grants (see contract §2); they are not invented in the
   browser or from a stale local map.
7. **Embedding.** A module opens in the Workspace as its own web app in a
   window (`kind: remote_module`), served from a subdomain of the same parent
   domain as the Workspace, with a server-side SSO handoff, a framing lock and
   a small window message protocol. It also works standalone in its own tab.
8. **Honest availability.** A module stays `planned` in the app registry until
   **every advertised gated service** passes acceptance evidence (contract
   §10). `connected` and `available` are earned, not declared. A single
   passing service does not unlock the whole module.
9. **Idempotency at the module boundary.** The Runtime ledger key is not
   enough by itself: the stable idempotency key MUST reach the module API, and
   the module MUST return the original result for repeated or concurrent
   requests with that key (same seam idea as
   [ADR-011](ADR-011-harness-execution-seam.md)).

The required capabilities for the SSO assertion, adapter status reporting and
module data store are stated in the contract. **No platform-wide vendor is
selected here** (capability-over-vendor rule). Creative OS's use of Supabase is
a product-internal choice inside its boundary, not a platform standard.

## Amendment (2026-12-26): built-in apps

**Status: Accepted by CEO LOO on 2026-12-26**, with Music Label as the first
approved built-in app. It changes this ADR for named built-in apps only. The rest of
this ADR stays Proposed and still describes satellites. Music Label is no longer a
candidate satellite, wherever this ADR or the contract lists it as one.

### Why

This ADR lists Music Label OS as a later satellite module, and rejects both
rebuilding product screens in the Workspace (Alternative B) and keeping product
entities in AION Data (Alternative D). Music Label has since been built the other
way: as a Workspace screen, with its record tables merged into `aion-data`
(migration `0025`). The rule and the code disagree, and the next product needs to
know which to follow.

The reasons for rejecting B and D were about products like Creative OS: a media
worker, large files, its own stack and release pace. Music Label has none of
those. A separate service, store, sign-in handoff and Runtime adapter would be
more to run and secure than the product itself.

### Decision

There are two kinds of product, and one test to tell them apart.

| | **Built-in app** | **Satellite module** |
|---|---|---|
| Screens | In the Workspace | Its own web app |
| Product records | `aion-data` | The module's own store |
| Reached through | Runtime routes for that app | A Runtime module adapter |
| First example | Music Label | Creative OS |

**A product may be a built-in app only if all of these are true.** Otherwise it is
a satellite.

1. Its records are small and structured. No media, file storage or large documents.
2. It needs no worker, queue or stack of its own.
3. It has no customers or sign-in outside the Workspace.
4. It can release at the Workspace's and Runtime's pace.
5. The Decision Owner approved it as built-in, by name, in this ADR.

Approved built-in apps: **Music Label** (CEO LOO, 2026-12-26); **CRM**, **Calendars** and
**Conversations** (CEO LOO, 2026-12-27, see [ADR-026](ADR-026-aion-owned-crm-records.md);
public booking pages not included).

**Rules for a built-in app's records**

- Every table is tenant-scoped, and PostgreSQL enforces who may read and change it.
  Contract and money records need a separate permission.
- The tables carry the app's own prefix, and only that app's Runtime routes write
  them. Core stays free of product logic.
- They are product records, not governance records. Missions, executions,
  approvals, side effects and outcomes keep their existing tables and meaning.
- Editing the app's own records is an authenticated Runtime write with a revision
  history. It is not an execution and doesn't claim to be. Anything with an effect
  outside those records (distributing, signing, paying, sending, publishing) is a
  governed action: a Service Catalog entry, policy, and approval where required.

**Links between products**

- One owner per record. Another product stores a reference: owning app, record kind
  and ID. It does not copy the record.
- A reference grants nothing. Opening it is a new read that the owner checks, so a
  person without access sees that it exists only where the owner allows that.
- A name kept beside a reference is a label for people, never the source of truth.
- A missing or removed record is shown as missing, not replaced or guessed.
- Music Label release records and Creative OS artwork therefore stay with their
  owners and point at each other.

**Moving from one kind to the other** needs its own decision here. Growing past any
of the five tests is the signal to raise it, not permission to move.

### What this does not decide

- Shared projects or assets. No such table is approved, in `aion-data` or elsewhere.
- Moving Creative OS or any other product. It stays a satellite.
- Turning anything on. Music Label records stay off in Runtime until enabled.

### Alternatives considered

- **Make Music Label a satellite, as first written.** Clean against this ADR, but
  needs a new service, store, SSO handoff and adapter, and moving the merged tables.
  Rejected for Music Label while it passes the five tests.
- **Put every product's records in `aion-data`.** Rejected: brings back the problem
  Alternative D describes, for media-heavy products above all.
- **Leave it undecided.** Rejected: each new app would settle it by accident.

### Consequences

- **Good:** small products ship without a second stack, sign-in or backup plan, and
  the ownership rule matches what is built.
- **Bad:** `aion-data` is no longer free of product tables. Its migrations and
  Runtime's releases now carry product changes, so a product mistake can delay a
  platform release.
- **Bad:** backups of `aion-data` now hold contract and royalty records for any
  tenant using Music Label, and need handling to match.
- **Risk:** "built-in" becomes the easy default. The five tests and the named list
  are the guard.

## Alternatives Considered

- **Alternative A: Fold Creative OS into `aion-products`.** One product
  monorepo. **Deferred, not chosen now:** Creative OS has its own stack
  (media worker, FFmpeg, its own Supabase and storage) and phase plan; moving
  it now costs a migration without changing the governance boundary. Revisit
  with a new ADR if a single product monorepo is funded (same reasoning as
  ADR-004 Alternative B).
- **Alternative B: Rebuild Creative OS screens natively inside the
  Workspace.** **Rejected:** copies product logic into the shell, contradicting
  the blueprint's "module contract, not copied logic" and coupling Workspace
  releases to media features.
- **Alternative C: Let the module keep its own approval and execution loop.**
  **Rejected:** creates a second control plane, the defect already flagged for
  the AION-Sys revenue copilot.
- **Alternative D: Store creative entities in AION Data.** **Rejected:** AION
  Data explicitly excludes product/content tables; large media and product
  schemas belong to the product. Choosing this alternative would keep the
  older data-layer / product-layer ownership text unchanged; we instead amend
  those docs for product-module satellites (Decision §2).
- **Alternative E: Open modules only as external links, no window
  embedding.** **Kept as fallback only:** links work without SSO but break the
  single-surface experience the Workspace exists to provide.
- **Alternative F: Operators approve on clients' behalf, quoting client
  consent in the note.** **Rejected:** attribution becomes asserted rather than
  authenticated, which ADR-005 and the approval-identity rules discourage.

## Consequences

### Positive

- Every product module (Creative OS, then Wealth OS, Music Label OS and others)
  integrates the same way. The Workspace, Runtime and module teams work from
  one contract.
- No second control plane: approvals, audit and outcomes for creative work land
  in the same Missions/Approvals surfaces as revenue work.
- AION Data stays free of product schemas; product teams keep ownership of
  their data and release pace.
- Client approvals are authenticated and attributable.

### Negative

- Two systems of record must be reconciled by reference ids; drift is possible
  and needs checks in acceptance tests.
- Runtime gains one adapter per module, plus catalog entries and proofs.
- The dual approval check (Runtime approval + module hash) adds implementation
  and test burden in both places.
- Window embedding needs a shared parent domain (not yet purchased), SSO
  signing keys and framing rules, which adds infrastructure work before the
  first connected module.
- Client principals add identity administration (provisioning, rotation,
  revocation) per client.
- One more satellite repository in the workspace map.

## Implementation Notes

Merge order follows [`.aion/standards/git.md`](../.aion/standards/git.md):
contract docs first, then Runtime, then product/frontend.

| Repository | Change | When |
|---|---|---|
| `aion-docs` | This ADR, the contract doc, the satellite page, index and map rows | Now |
| `aion-creative-os-CVD` | Record this ADR in `docs/ecosystem.md`; add `tenant_id` scoping and Runtime approval-id binding with the approval phase (its Phase 4); a server API for the adapter; SSO exchange; framing lock | With its Phase 4–5 work |
| `aion-runtime` | `creative` adapter (fake backend first), catalog entries, proof matrix in the operator-loop evidence format | After Creative OS Phase 5 exists |
| `aion-data` | None expected: executions, approvals, side effects and outcomes already cover it. Any new need goes through a migration and its own review | — |
| `aion-command-center` | `creative-os` manifest (stays `planned`), SSO assertion issuer, window message protocol, module artifacts in Missions | After OS-004 |
| `aion-infra` | Parent domain, subdomains, TLS, signing-key storage | When the domain is purchased |

Sequencing guard: GE-001 and the Pilot-to-Revenue Program keep priority.
Creative OS integration work starts only after Creative OS completes its own
Phases 2–5 and Workspace OS-004 lands.

## Follow-up Decisions

- **Creative OS mission charter.** Drafted as
  [MISSION-CREATIVE-001](../missions/MISSION-CREATIVE-001-creative-os-client-shorts.md)
  (Defined, proposed); it must be approved before integration build.
- **Build map.** Working sequence, backlog and open decisions:
  [roadmap/aion-build-map-creative-os.md](../roadmap/aion-build-map-creative-os.md).
- **Adapter status reporting.** Polling vs callback from module to Runtime:
  the contract requires at least one; mechanism chosen during the first
  adapter build, by ADR only if it changes a cross-repo contract.
- **SSO assertion format and key management.** Capability and Runtime-authority
  binding stated; technology deferred.
- **Workspace repository status.** `aion-command-center` is not yet listed in
  the repository maps; its canon/satellite status needs recording (relates to
  ADR-013).
- **Desktop modules.** ColorGrade and other local tools as `local_native` apps
  via the planned Native Companion (V2): separate decision when that program
  starts.
- **Consumer front end.** IclipU (self-serve consumer clipper on Creative OS
  services) depends on Workspace customer identity; separate decision.
