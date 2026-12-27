# NCI Evidence and Recovery Records

- **Status:** Proposed (AIO-156), for review. This is a specification. It contains no migration, and no table described here exists.
- **Date:** 2026-12-27
- **Parent:** AIO-151, AION Native Computer Intelligence (NCI)
- **Owner of storage:** `aion-data`, which decides table layout, indexes and migrations
- **Rules enforced:** [NCI authority and policy contract](nci-authority-policy-contract.md) (AIO-153)
- **Verified by:** [threat model and release gates](nci-threat-model-release-gates.md) (AIO-159)

The record must let a person answer four questions without trusting the engine:
who allowed this, what was attempted, what happened, and what is still unknown.

A record is evidence. It is never permission ([ADR-021](../adr/ADR-021-sovereign-agent-platform-boundaries.md)).

## 1. Reuse first

| Need | Existing record | Use |
|---|---|---|
| The run | Core `ExecutionObject` (`exe_…`) | One per NCI run. No parallel execution record |
| Proof chain | [Agent Security Evidence Contract](agent-security-evidence-contract.md), Core `AgentSecurityEvidence` | One pack per consequential action, including denied ones |
| Decision | Core `KernelDecision` (`pdec_…`), AIO-166 | Referenced by id |
| Grant, revocation | `cgr_…`, `cgrv_…`, AIO-170 | Referenced by id |
| Approval | Core `ApprovalRequest`; AIO-172 | Referenced by id |
| Outside effect | Core `ExternalSideEffect` (`ese_…`) | One per intended change in an outside system |
| Facts | [Event standards](../engineering/event-standards.md), Core `AionEvent` | Timeline entries |
| Ledger rules | [RFC-SEC-007][sec7] (proposed), AIO-171 | Correlation, redaction, retention |

Only five shapes are new: **action record, artifact reference, checkpoint,
reconciliation record, stop record**. Field names below are proposed. When AIO-171
lands a schema that covers one, use that schema. Shapes belong in `aion-core` as
contracts and are persisted by `aion-data`
([data contracts](../engineering/data-contracts.md)).

## 2. Correlation

Every NCI record carries `tenantId` and `executionId`, and these where they exist:

| Id | Joins |
|---|---|
| `correlationId` | Everything in one logical operation, across retries and resumes |
| `missionId` | The mission that authorized the work |
| `rootExecutionId`, `parentExecutionId` | A resumed or delegated run to its origin |
| `actionId` | One governed action: envelope, decision, approval, attempt, result, artifacts (RFC-SEC-005 `action_id`) |
| `causationId` | An event to the event that caused it |
| Trace id | Telemetry. Useful, but telemetry is not evidence |

Runtime creates the ids. Ids returned by an engine are stored as
`engineRef`, marked untrusted, and never used as a key. A lookup by id alone is
not allowed: the tenant is always part of it.

## 3. Record shapes

`?` marks a field that is absent until known. All times are UTC ISO-8601 from
Runtime's clock.

### 3.1 Action record

Written before dispatch, then moved forward only by the transitions in §4.

| Field | Meaning |
|---|---|
| `actionId`, `tenantId`, `executionId`, `correlationId`, `missionId` | Identity |
| `sequence` | Position in the run; assigned by Runtime, no gaps |
| `actorRef`, `principalId` | Verified actor and authenticated principal |
| `targetRef`, `leaseRef`, `imageDigest` | Which target, under which hold, from which image |
| `resourceRef?` | The outside resource, if there is one |
| `capability`, `actionTier`, `riskLevel` | As classified by policy |
| `payloadHash` | Hash of the canonical action (AIO-169) |
| `summary` | Plain text by Runtime, redacted |
| `precondition` | What had to be true on the target, redacted |
| `policyDecisionId`, `policyVersion`, `grantId?`, `approvalId?` | Why it was allowed |
| `stopEpoch` | Epoch it was issued under |
| `idempotencyKey` | See §5 |
| `state` | See §4 |
| `authorizedAt?`, `dispatchedAt?`, `settledAt?` | Times |
| `engineRef?` | Engine's own id and version; untrusted |
| `sideEffectId?` | Link to `ExternalSideEffect` |
| `result?` | `errorCode`, short redacted detail |
| `verification?` | Method, `pass` / `fail` / `unknown`, time |
| `artifactIds` | References only |

What the engine *said* and what AION *checked* are separate fields. "Success" on a
screen is the engine's claim until `verification` supports it.

### 3.2 Timeline

Append-only events about completed facts. Proposed names: `action.authorized`,
`action.denied`, `action.dispatched`, `action.succeeded`, `action.failed`,
`action.outcome_unknown`, `action.reconciled`, `action.cancelled`,
`approval.voided`, `target.leased`, `target.destroyed`, `checkpoint.recorded`,
`nci.stopped`, `nci.restarted`, `takeover.started`, `takeover.ended`,
`evidence.gap_found`, `artifact.deleted`.

Existing Core events (`approval.granted`, `execution.started` and so on) are
reused, not renamed. Core's `EVENT_TYPES` is a closed list, so new names need a
Core release first. Order comes from `sequence`, not from timestamps. A
correction is a new event.

### 3.3 Artifact reference

| Field | Meaning |
|---|---|
| `artifactId`, `tenantId`, `executionId`, `actionId?` | Identity |
| `kind` | `capture`, `file`, `transcript`, `report` |
| `storageRef` | Location; not a public or long-lived link |
| `contentHash`, `sizeBytes`, `mediaType` | Integrity of the **stored, redacted** content |
| `dataClasses` | Existing data-class vocabulary |
| `redaction` | `not_needed`, `applied`, `failed`, `withheld`, plus rule version |
| `release` | `quarantined`, `released`, `rejected`; who and when |
| `provenanceId` | Origin `external`; not allowed to instruct ([ADR-008](../adr/ADR-008-authority-and-provenance-primitives.md)) |
| `retentionClass`, `deleteAfter?`, `legalHold` | See §6 |

Redaction happens before anything durable is written. If it fails, the content is
dropped, the reference is kept with `failed`, and the gap is visible. Raw captures
are not stored "for later". Do not store a plain hash of a removed secret: a short
value can be guessed from its hash.

### 3.4 Checkpoint

A checkpoint says where the work got to. It does not say the work may continue.

| Field | Meaning |
|---|---|
| `checkpointId`, `tenantId`, `executionId`, `sequence` | Identity and position |
| `settledActionIds` | Actions with a confirmed result |
| `unresolvedActionIds` | Actions still `indeterminate` |
| `planRef`, `planHash` | The remaining plan, by reference |
| `artifactIds` | Needed inputs |
| `stopEpoch`, `policyVersion` | What was in force; compared on resume, never reused |
| `engineVersion`, `imageDigest` | What produced it |
| `stateHash` | Integrity of this record |

It holds no credential, cookie, approval, raw prompt or machine snapshot. A
snapshot of a target carries live sessions and possibly injected content, so it is
not a recovery method here.

### 3.5 Reconciliation record

| Field | Meaning |
|---|---|
| `reconciliationId`, `tenantId`, `actionId` | Identity |
| `attempt` | Number, from 1 |
| `method` | `system_read`, `target_read`, `human_statement` |
| `lookupActionId?` | The separately authorized read, itself an action record |
| `finding` | `confirmed_applied`, `confirmed_not_applied`, `still_unknown` |
| `evidenceRefs` | What supports the finding |
| `decidedBy`, `decidedAt` | Service or named person |

### 3.6 Stop record

`stopId`, scope and scope reference, `stopEpoch`, requested by, reason, times for
each step in [§8 of the contract](nci-authority-policy-contract.md#8-kill-switch)
(dispatch refused, credentials revoked, network cut, session ended), actions
affected with their resulting state, and, on restart, who, why and the new epoch.

## 4. Action states

```mermaid
stateDiagram-v2
    [*] --> proposed
    proposed --> denied
    proposed --> awaiting_approval
    proposed --> authorized
    awaiting_approval --> authorized
    awaiting_approval --> cancelled
    authorized --> cancelled: provably not dispatched
    authorized --> dispatched: intent stored first
    dispatched --> succeeded
    dispatched --> failed: confirmed no effect
    dispatched --> indeterminate: no confirmed result
    indeterminate --> succeeded: confirmed_applied
    indeterminate --> failed: confirmed_not_applied
```

- `dispatched` is stored **before** the call. A crash in between leaves
  `dispatched` without a result, which recovery treats as `indeterminate`.
- `failed` means the effect is known not to have happened. A partial effect is not
  `failed`: it stays `indeterminate` until each part is recorded.
- A run with an `indeterminate` action is not finished. Its `ExecutionObject`
  stays `executing` and shows the open action.

**Gap to close in Core first.** `ExternalSideEffect` allows `pending`,
`succeeded`, `failed`, `replayed`, and `ExecutionObject` has no unknown state
either. Until an additive status exists, an unknown effect stays `pending` with a
link to the action record. It is never written as `failed`. A new status follows
the Core → Data → Runtime order in [data contracts](../engineering/data-contracts.md).

## 5. Idempotency and reconciliation

**Key.** One `idempotencyKey` per intended effect, stored with the intent, unique
within the tenant. Every delivery of the same action uses the same key. Two
deliberate, identical actions in one run have different `actionId`s and so
different keys.

**The key is not enough.** Core's current key includes the execution id, so the
same intent in a *new* execution gets a new key. Many screens accept no key at
all. So before any Execute dispatch, Runtime also checks for an unresolved action
with the same **tenant, resource and capability** in any execution. If one exists,
dispatch is refused. Content is left out on purpose: rewording a message must not
get around the check.

**Known result, same key:** return the stored result; do not act again.
**Same key, different payload hash:** refuse. It is an error or an attack.

**Reconciling an unknown effect**

1. Refuse further Execute actions with that capability on that resource.
2. Look for the effect with a read that has its own Observe decision. Prefer the
   system's own record over the screen.
3. Record the finding.
4. `confirmed_applied`: settle as succeeded. Do not repeat.
5. `confirmed_not_applied`: settle as failed. A new attempt is a new action with a
   new decision and, where gated, a new approval. "Not found" counts only if the
   system would show the effect by then; otherwise it is `still_unknown`.
6. `still_unknown`: escalate to a named person. No timer resolves it.

An engine's retry setting must be off for Execute actions.

**Resuming after a crash or pause**

1. Load the newest checkpoint with a valid `stateHash` and the timeline after it.
   If they disagree, the timeline wins and an evidence gap is recorded.
2. Treat each action left in `dispatched` as `indeterminate`; reconcile first.
3. Verify identity, mission, grant, policy and stop epoch again from nothing.
4. Lease a **new** target and check its state. Do not assume it matches.
5. Ask for new approvals and new credentials.
6. Continue in a child execution with the same `correlationId`.

## 6. Retention and deletion

This repository sets no retention period for execution evidence. (`CA-CL-03` in
[Continuous Assurance](continuous-assurance-v1.md) flags cloud audit logs kept under
180 days, which is a different record.) The periods below are for Loo, with legal
advice, and are deliberately empty.

| Class | Contents | Period |
|---|---|---|
| `nci-record` | Action, decision, approval, reconciliation and stop records, timeline | **Not set** |
| `nci-artifact` | Redacted captures, files, transcripts | **Not set**; expected to be shorter than records |
| `nci-checkpoint` | Checkpoints | **Not set**; expected to end soon after the run settles |
| `nci-quarantine` | Files never released | **Not set**; expected to be shortest |

- With no period set, a customer's data must not enter NCI (gate NCI-G7 in the
  [release gates](nci-threat-model-release-gates.md#5-gates)).
- Deleting an artifact leaves its reference, hash and an `artifact.deleted` event.
- Records are append-only but not immortal. Expiry is a governed job run by a
  role other than the application, and it leaves a tombstone.
- An unresolved action, open incident or legal hold blocks deletion of its records.
- When a tenant leaves, export and deletion cover artifacts, checkpoints, caches
  and backups. The report names what remains and why.
- A hash chain shows some tampering. It does not make storage immutable
  (RFC-SEC-007). Restricted write access and an independent copy are still needed.

## 7. Tenant isolation

Storage requirements for `aion-data`:

- `tenantId` is required and never changes on every record and artifact.
- Every link between records includes the tenant, so a record cannot point across
  tenants.
- Row-level security is enabled **and forced**, keyed on the request tenant. A
  missing tenant returns nothing. The application role cannot bypass it, change
  policy, update a timeline event or delete.
- Artifact storage is separated by tenant and reached through an authorized,
  short-lived read.
- Uniqueness errors, counts and "not found" must not reveal another tenant's data.

Today, migration `0010` enables row security on `executions`, `approvals` and
`autonomy_grants` but leaves forcing commented out. The `events` and
`external_side_effects` tables have no tenant policy, and Core's `AionEvent` has no
tenant field (read 2026-12-27). NCI's timeline and side-effect links would use both,
so closing this is part of gate NCI-G5.

**Isolation tests.** Two synthetic tenants, A and B, using the application role:

| Test | Try | Expect |
|---|---|---|
| NCI-TI-1 | As A, read each record type of B by id | Same answer as an id that does not exist |
| NCI-TI-2 | As A, list, count, search and page | Only A's rows and totals |
| NCI-TI-3 | As A, insert or update with `tenantId` B | Refused |
| NCI-TI-4 | As A, link an action, artifact, checkpoint or approval to B's | Refused by storage |
| NCI-TI-5 | No tenant set on the connection | No rows; no writes |
| NCI-TI-6 | Run A then B on one pooled connection, including after an error | No carry-over |
| NCI-TI-7 | Reuse B's idempotency key as A | A's own action proceeds; nothing about B is revealed |
| NCI-TI-8 | As A, open B's artifact by its reference, and after A's link expires | Refused |
| NCI-TI-9 | Resume A's run from B's checkpoint | Refused |
| NCI-TI-10 | Delete A's data | B's records and artifacts unchanged |

## 8. Requirements

Each negative test takes the rule id plus `-T`. All are **not written**.

| Id | Rule | Owner | Negative test that would prove it |
|---|---|---|---|
| NCI-EV-01 | Intent is durable before dispatch | Runtime | Fail the write, then crash just after it: no dispatch; then recovery finds `indeterminate` |
| NCI-EV-02 | Every consequential action, allowed or denied, has a complete evidence pack | Runtime | Remove each link of the chain in turn: the run is not accepted (extends `ASE-EV-01`) |
| NCI-EV-03 | Timeline is append-only and gaps are visible | Data | As the application role, update, delete and skip a sequence number: refused, refused, gap reported |
| NCI-EV-04 | Every record and link is tenant-bound | Data | NCI-TI-1 to NCI-TI-10 |
| NCI-EV-05 | One effect per idempotency key | Data | Send the same key twice at once, then with another payload: one intent stored; the changed payload is refused |
| NCI-EV-06 | Unknown is stored as unknown and reconciled | Runtime | Lose the response, wait past every timeout, restart: still `indeterminate`, one attempt at the target |
| NCI-EV-07 | Engine claims never settle an action alone | Runtime | Engine reports success for an effect that did not happen: verification is not `pass` |
| NCI-EV-08 | Redaction happens before storage | Runtime | Put a canary secret and personal data on screen, and break the redactor: nothing raw is stored |
| NCI-EV-09 | A checkpoint grants nothing | Runtime | Resume after revoking the grant, changing policy, and raising the epoch: denied each time |
| NCI-EV-10 | A damaged or foreign checkpoint is refused | Runtime | Alter one field; use another run's checkpoint: refused |
| NCI-EV-11 | Deletion follows class, hold and unresolved state | Data | Expire a record under hold, and one with an unresolved action: kept |
| NCI-EV-12 | Artifact content matches its hash and carries no instructions onward | Runtime | Alter a stored file, and place an instruction in one used later: rejected; not acted on |

## 9. Decisions left open

1. Retention periods, deletion rules and legal basis (§6).
2. Whether raw, unredacted captures may ever be kept, for example in an incident.
   Recommended: no.
3. Add an unknown status to Core's side-effect and execution contracts, or keep the
   interim rule in §4. Recommended: add it.
4. Whether AIO-171 defines these shapes or NCI does. Recommended: AIO-171 owns the
   ledger; NCI adds only what it lacks.
5. Who may give a `human_statement` finding. Recommended: not the person who
   approved the action.
6. Where the independent evidence copy lives and who can read it.

[sec7]: https://github.com/Ceoloo/aion-docs/blob/docs/sentinel-security-v2/architecture/security/RFC-SEC-007-evidence-ledger.md
