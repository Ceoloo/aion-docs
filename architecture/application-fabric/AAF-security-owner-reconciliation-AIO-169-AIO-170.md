# AAF Security-Owner Reconciliation — AIO-169 / AIO-170

- **Status:** Cross-project coordination proposal; owner acceptance pending
- **Related issues:** [AIO-169](https://linear.app/aion-empire/issue/AIO-169/p0-governed-action-envelope-v1), [AIO-170](https://linear.app/aion-empire/issue/AIO-170/p0-capability-grants-and-revocation-v1), [AIO-177](https://linear.app/aion-empire/issue/AIO-177)
- **Related design:** [AAF-177 Canonical Contract Crosswalk](AAF-177-canonical-contract-crosswalk.md)
- **Review date:** 2027-01-01

## 1. Purpose and non-duplication rule

This note is the AAF integration request to the existing security owners. It does not replace RFC-SEC-005 / RFC-SEC-006, create a second authorization format, or declare either security contract accepted.

AAF requires a per-operation authorization decision at Runtime adapter dispatch. It will consume the canonical signed envelope from AIO-169 and effective capability grant semantics from AIO-170. AAF-specific context is limited to:
- exact application connection ID and version;
- exact adapter manifest version and immutable artifact digest;
- exact existing Core ServiceKey/capability;
- normalized resource scope and input digest binding;
- operation result/provenance references.

These values must be bound into the canonical AIO-169 envelope only where the AIO-169 owner agrees they belong in the signed claims. AAF must not add an AAF token or grant object.

## 2. Existing source primitives are not equivalent to the final contracts

### Core authority and autonomy

At Core baseline `2e9482cf24a6bff1841feeea297890e830335a01`:
- `DelegatedAuthority` includes authority ID, subject principal, principal chain, parent authority, tenant, capability/tool/data scopes, risk/autonomy ceilings, budget, provenance, status, creation/expiry/revocation.
- `AutonomyGrant` includes grant ID, agent, optional serviceKey/capability, tenant, environment, current/eligible autonomy levels, evidence, status, grant reason, grantedBy, risk waiver ceiling and review/revocation fields.
- `AuthorizationRequest` binds agent, tenant, environment, service/capability, mission/objective, permissions/autonomy, action, resource tenant/refs/data classes, approval/execution IDs, cost and risk.

These are strong existing primitives, but none alone is the complete AIO-169 signed per-operation envelope. Nor should `AutonomyGrant` be assumed to equal the AIO-170 final capability-grant contract: its semantics are earned autonomy/approval waiver and its scope is agent × service/capability × tenant × environment, not a complete per-operation connection/resource grant.

### Runtime admission and dispatch

The existing Runtime connector registry documentation says `intent.submit` is preflight only and issues no token; dispatch must derive a canonical command from authenticated context, apply Core/Compute gates, recheck authorization immediately before dispatch and retain durable idempotency/reconciliation. The governed connector gateway similarly records an inert receipt and does not create a command, approval, execution or provider call.

Therefore AAF must dispatch through the existing Runtime gateway and must not use UIF-002/003 admission/receipt as a dispatch authorization.

### Sentinel identity

The AAF source inventory records Runtime's pinned Sentinel dependency at `b2ff8d26e0a0c2ed3265bb72440f346fc15d80b7`. The current review has not independently inspected the complete Sentinel source at that exact pin. AIO-169/AIO-170 acceptance must explicitly identify the Sentinel trust/identity binding interface and exact source evidence; no claim of completed Sentinel source verification is made here.

## 3. AIO-169 owner contract — signed per-operation envelope

AIO-169's Linear scope calls for signed payload binding, nonce, audience, replay and tamper tests, and explicitly orders mapping the existing Runtime payload/approval binding before implementation.

### Required owner decisions

| Decision | Proposed AAF integration requirement | Owner acceptance needed |
|---|---|---|
| Canonical payload | Versioned canonical bytes and deterministic field ordering/encoding | AIO-169 defines exact serialization and version migration |
| Signature | Algorithm allow-list, key ID, verification and key rotation/trust behavior | AIO-169 defines cryptographic contract and failure behavior |
| Issuer | Runtime/Sentinel trusted issuer identity | AIO-169 confirms issuer and key trust source |
| Audience | Exact Runtime adapter dispatch boundary/service audience | AIO-169 defines audience syntax and mismatch denial |
| Subject/tenant | Authenticated principal/actor binding and canonical tenant | AIO-169 identifies trusted claim source; Runtime derives actor/tenant |
| Action binding | Exact ServiceKey, capability and operation | AIO-169 defines required claims and canonical matching |
| Execution binding | Command/execution/mission identity and lineage | AIO-169 specifies required identifiers and anti-cross-bind rules |
| Resource scope | Exact normalized resource refs and data classes | AIO-169 specifies digest/claim coverage |
| App connection | Connection ID + version | AAF requests owner decision: signed claim vs verified server-side context digest |
| Adapter identity | Manifest version + immutable artifact digest | AAF requests owner decision: signed claim vs verified server-side context digest |
| Input digest | Canonical digest of validated normalized operation input | AIO-169 defines canonicalization and digest coverage |
| Time | issued-at, not-before if supported, expiry, clock-skew tolerance | AIO-169 defines bounds and stale-token behavior |
| Nonce/replay | Unique nonce and atomic one-time consumption at dispatch | AIO-169 defines store, retention, concurrency and restart behavior |
| Approval | Exact approval ID and execution binding where required | AIO-169 maps existing approval payload; no approval bypass |
| Failure | Bad signature, wrong issuer/audience, expiry, replay, stale policy/grant or digest mismatch deny | AIO-169 defines stable denial codes and negative tests |

**AIO-169 must answer:** are connection ID/version and adapter digest first-class signed claims, or are they server-derived context fields included in the signed digest? Either is acceptable if tamper-proof and checked at final dispatch; AAF must not choose a parallel format.

## 4. AIO-170 owner contract — effective capability grant and revocation

AIO-170's Linear scope calls for scoped grants, explicit deny, expiry and revocation tests. Its issue record states Runtime #87 grant issuance is partial; mapping Core autonomy grants to the capability-grant contract, expiry, revocation race, replay and staging evidence remain open.

### Required owner decisions

| Decision | Proposed AAF integration requirement | Owner acceptance needed |
|---|---|---|
| Grant identity | Stable grant ID and immutable version | AIO-170 defines ID/version and supersession semantics |
| Subject | Actor/agent/principal binding | AIO-170 defines exact subject binding and delegation chain |
| Tenant | Exact tenant ID | AIO-170 requires strict tenant match |
| Operation scope | ServiceKey + capability allow-list | AIO-170 defines whether both are required and how aliases are prohibited |
| Resource/data scope | Exact resource refs, data classes and provider scope relationship | AIO-170 defines normalized resource matching; provider scopes cannot widen AION grant |
| Explicit deny | Deny wins over allow/grant | AIO-170 defines precedence across actor deny, grant, policy and connection |
| Expiry | Effective grant expires at earliest relevant grant/delegation bound | AIO-170 defines expiry and clock-skew handling |
| Revocation | Immediate effective revocation at final dispatch check | AIO-170 defines cache invalidation/freshness and revocation race |
| Connection state | Disabled/revoked connection independently denies | AAF proposes conjunction; AIO-170 confirms whether connection state participates in effective grant resolution or remains a separate Runtime admission check |
| Adapter qualification | Unqualified/revoked digest denies | AAF proposes separate Runtime admission check; grant must not authorize unqualified code |
| Final dispatch | Fresh lookup/check after approval and immediately before adapter call | AIO-170 defines atomicity/fencing and in-flight semantics |
| Replay | Envelope replay is AIO-169; grant freshness/version is AIO-170 | Explicitly avoid duplicate replay store in grant contract |
| Evidence | Grant ID/version, policy decision, deny reason and final check evidence | AIO-170 defines persisted evidence needed for acceptance |

**AIO-170 must answer:** does the final grant represent a scoped authority record separate from existing `AutonomyGrant`, or is the existing type extended/normalized? AAF only requires an accepted effective grant decision for the exact service, tenant, actor, resources and operation. It does not require a particular new type.

## 5. Composed Runtime decision

Runtime may dispatch an AAF adapter operation only when all checks pass:

1. Authenticate request through Sentinel-supported trust path.
2. Resolve current principal → canonical actor binding; derive tenant from trusted server context.
3. Confirm tenant, actor and mission/execution lineage.
4. Resolve active application connection ID/version, if required for that adapter.
5. Resolve exact qualified immutable adapter manifest/digest.
6. Resolve existing Core ServiceKey/capability and evaluate current Core policy, risk and approval.
7. Resolve current AIO-170 effective grant; require exact subject, tenant, operation, resource/data scope, unexpired, unrevoked, no deny.
8. Validate AIO-169 envelope signature, issuer/audience, times, nonce/replay, execution/approval/resource/input binding.
9. Recheck grant, connection and manifest admission immediately before dispatch; no stale preflight or cached grant is authority.
10. Record evidence and outcome through existing Runtime/Data paths.

Any absent, stale, ambiguous, expired, revoked or mismatched state denies. AIO-169 envelope validity does not replace AIO-170 grant validity; AIO-170 grant validity does not replace AIO-169 signature/replay validation; both do not replace Core policy/approval or Sentinel identity binding.

## 6. Owner coordination checklist

### AIO-169
- [ ] Owner confirms exact RFC-SEC-005 document path/revision and canonical schema.
- [ ] Owner decides signed-claim vs server-context binding for connection ID/version and adapter digest.
- [ ] Owner publishes canonicalization, signature, issuer/audience, expiry/skew and nonce/replay contract.
- [ ] Owner publishes negative tests and exact source/CI evidence.
- [ ] Runtime/Sentinel/Data integration boundary and source pins are named.

### AIO-170
- [ ] Owner confirms exact RFC-SEC-006 document path/revision and grant schema.
- [ ] Owner resolves relation to Core `AutonomyGrant` and `DelegatedAuthority`.
- [ ] Owner publishes exact scope, deny precedence, expiry and revocation semantics.
- [ ] Owner proves final-dispatch revocation race and replay/freshness behavior.
- [ ] Owner publishes staging evidence and exact source/CI evidence.

### AAF
- [ ] Consume the accepted AIO-169/AIO-170 schemas without local forks.
- [ ] Add only app connection and adapter digest context approved by security owners.
- [ ] Keep Runtime as the sole dispatch boundary.
- [ ] No AAF authorization implementation until both security owners accept their contracts and AAF crosswalk is updated to exact versions.

## 7. Current status and limits

As of 2027-01-01, both Linear issues are In Progress. AIO-169 has not yet recorded accepted canonical schema/evidence. AIO-170 records partial Runtime grant issuance but still lists mapping, expiry, revocation-race, replay and staging evidence as open. This note is a precise owner integration request, not an assertion that the security owners have accepted the proposed mappings.

No Sentinel source-level verification at the pinned SHA, integration tests, staging tests, database inspection, cryptographic verification, production deployment or code changes were performed as part of this design note.
