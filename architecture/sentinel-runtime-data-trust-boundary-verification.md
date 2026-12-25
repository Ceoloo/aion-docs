# Sentinel → Runtime → Data Trust-Boundary Verification Plan

- **Status:** Active plan (not an approval)
- **Date:** 2026-11-09
- **Brief:** [../.aion/research/techops-monday-brief-2026-11-09.md](../.aion/research/techops-monday-brief-2026-11-09.md)
- **Linear:** [AIO-121](https://linear.app/aion-empire/issue/AIO-121/p0-forge-persistent-keycloak-staging-authorization-security-sign-offs) · [AIO-122](https://linear.app/aion-empire/issue/AIO-122/aio-121-security-approval-independently-review)
- **Runtime draft:** `aion-runtime/docs/sentinel-keycloak-gateway.md`
- **Data draft:** `aion-data/docs/sentinel-identity-bindings.md`
- **Evidence contract:** [agent-security-evidence-contract.md](agent-security-evidence-contract.md)

The standard human approval path below remains normative. The founder has
accepted a limited alternate reviewer-staffing procedure in
[ADR-022](../adr/ADR-022-solo-founder-governance.md) for the dedicated
`solo-founder-synthetic-staging-v1` profile only; it is not authorization to
instantiate that profile or to run this staging test. The earlier NOT APPROVED
decision and all evidence/platform gates remain.

This plan is the **verification gate** for the Sentinel → Runtime → Data
identity boundary. Completing the checklist produces evidence for human
approvers. It does **not** authorize merge, migration, staging deploy, Forge
workers, or production.

```text
CI green ≠ interoperable ≠ staging-approved ≠ production-ready
```

## 1. Trust-boundary statement

```text
Bearer JWT
  → pinned Sentinel Keycloak RS256 verification
  → aion_auth.principal_bindings (exact iss / sub / azp)
  → durable actors
  → Runtime Principal
  → existing tenant + policy + human-approval gates
```

| Component | Owns | Must not own |
|---|---|---|
| **Sentinel** | Token signature / issuer / audience / client allow-list verification | Tenant grants, actor minting, policy, approvals |
| **Runtime** | Gateway authn → Principal; fail-closed on missing binding / revoked actor | Self-provisioning from roles/email/groups/headers |
| **Data** | Durable `actors` + `aion_auth.principal_bindings`; SELECT-only for `aion_app` | Public GraphQL/PostgREST/agent write to bindings |
| **Keycloak** | Staging realm IdP (HTTPS, MFA, short-lived tokens) | AION policy decisions |

No self-provisioning. No dynamic grants from token claims. Binding defaults
**disabled** until an auditable admin activation outside Runtime.

## 2. Preconditions (blockers)

Do not start persistent staging probes until all are true:

| # | Precondition | Evidence |
|---|---|---|
| P1 | Named operator selects non-production GCP staging project, region, network boundary, cost budget, tenant fixture, window, rollback owner | Signed slot on AIO-121 |
| P2 | Standard: named **independent human** security reviewer assigned (AIO-122); no AI auto-approval. ADR-022 alternate only: separate Astra technical/security reviews and founder scope acceptance | Actual human reviewer identity, or separately labeled AI review records + explicit founder human acceptance for the eligible profile |
| P3 | Named, actually authorized human infrastructure maintainer assigned for digest / migration / Keycloak secret handling; only eligible ADR-022 profile may combine with founder operator | Maintainer identity, actual permissions and protection checks recorded |
| P4 | Infra staging auto-deploy risk understood; protected Environment / manual dispatch preferred ([aion-infra#26](https://github.com/Ceoloo/aion-infra/pull/26) or equivalent) | Policy decision recorded |
| P5 | Disposable CI Keycloak evidence exists and is labeled **CI-only** (not staging approval) | Artifact links on AIO-121 |
| P6 | Data #30 (raw pool tenant-scope bypass) reviewed or explicitly residual-risk accepted for staging only | Issue link + decision |

## 3. Dependency merge order

Human-approved merges only; each step re-pins consumers before the next.

| Step | Repository / PR | Exit evidence |
|---|---|---|
| D1 | Sentinel PR (pinned package + checksum + negative unit tests) | Reviewed SHA / digest |
| D2 | Data migrations **0015** (bindings) + **0016** (append-only security evidence) on disposable DB | Privilege tests: `aion_app` SELECT-only on `aion_auth`; no public/client write |
| D3 | Runtime Keycloak gateway opt-in + Forge audit-only bridge (workers **OFF**, always 409 after audited request) | Review + image digest |
| D4 | Runtime real-Keycloak interoperability suite (HTTPS JWKS, rotation, expiry, logout limits, IdP outage, RLS readback) | CI artifact retained; still not staging approval |
| D5 | Infra staging release guard (no accidental push-to-deploy for this gate) | Maintainer sign-off |
| D6 | Refresh Runtime dependency pins to independently reviewed main commits; rerun acceptance/image pipeline | Pin diff + green verify |

## 4. Staging probe sequence (synthetic only)

Authorized operators only. Synthetic identities. Short-lived secrets. No
privileged agent shell. No customer data. Forge workers remain **DISABLED**.

### 4.1 Environment bring-up

1. Apply migrations via authorized migrator (not Runtime DB URL).
2. Confirm grants: `aion_app` has `USAGE` on `aion_auth` + `SELECT` on
   `principal_bindings` only; no INSERT/UPDATE/DELETE.
3. Stand up Keycloak staging realm: HTTPS, audience mapper, Auth Code + PKCE,
   MFA, access-token max age ≤ 5 minutes, no real customer identities.
4. Provision **disabled** test bindings through operator-controlled admin route
   outside Runtime; enable only the fixtures needed for the probe window.
5. Set Runtime staging:

```text
AION_AUTH_PROVIDER=keycloak
AION_AUTH_MODE=required
AION_KEYCLOAK_ISSUER=<exact HTTPS realm>
AION_KEYCLOAK_AUDIENCE=aion-runtime
AION_KEYCLOAK_ALLOWED_CLIENTS=<exact clients>
AION_GATEWAY_API_KEYS=<empty>
```

### 4.2 Positive path (must pass)

| Probe | Expected |
|---|---|
| Valid JWT → Sentinel verify → active binding → durable actor → Principal | Authenticated request reaches policy boundary |
| Tenant-scoped command within grants | Allowed under existing policy |
| Append-only security / execution evidence write + readback | Durable row; tenant isolation held |
| Forge audit-only bridge (if in scope) | Audited request recorded; **409**; no worker execution |

Each consequential probe must emit an
[Agent Security Evidence Contract](agent-security-evidence-contract.md) record
(or equivalent pack fields) covering:

```text
agent_id → principal → tenant → policy → requested action
  → authorization → execution trace → result → verification
```

### 4.3 Negative / fail-closed probes (must deny)

| Probe | Expected |
|---|---|
| Expired token | Deny |
| Wrong issuer / audience / client (`azp`) | Deny |
| JWKS key rotation (old key overlap + new key remote reload) | Accept only currently valid keys; no panic |
| Disabled / revoked / expired binding | Deny |
| Revoked / suspended durable actor | Deny |
| Cross-tenant header or resource | Deny |
| Missing Data / IdP outage (cold verifier + warm verifier) | Deny |
| Backchannel logout alone (signed token still unexpired) | Document residual; **binding disable / introspection** required for immediate contain |
| Non-empty API keys while Keycloak required | Config reject / fail closed |
| Attempted self-provision from token roles/email/groups | Deny; no actor mint |

### 4.4 Rollback drill (must evidence)

1. Flip `AION_AUTH_PROVIDER=api-key` (or prior trusted mode).
2. Restore last trusted Runtime image digest.
3. Disable / revoke test bindings.
4. Confirm migrations remain forward-only (no drop without approved follow-up).
5. Record time-to-rollback and who executed it.

## 5. Evidence pack (required before any R3 decision)

Store under operator-controlled evidence location; link from AIO-121.

| Artifact | Contents |
|---|---|
| Revision matrix | Exact SHAs / digests for Sentinel, Data, Runtime, Infra, Keycloak image |
| Config redaction | Issuer URL pattern, audience, clients — **no secrets** |
| Probe log | Pass/fail table for §4.2–§4.4 with timestamps |
| Evidence contract samples | ≥1 positive + ≥1 denied consequential execution pack |
| Privilege proof | DB grant query output for `aion_auth` |
| Rollback proof | Provider flip + digest restore timestamps |
| Residual risks | Logout semantics, Data #30, pin draft SHAs, anything deferred |

## 6. Standard approval slots (human only)

| Slot | Role | Authorizes |
|---|---|---|
| S1 | Operator | Staging target + budget + window |
| S2 | Independent security reviewer | Threat model + chain of trust (AIO-122) |
| S3 | Infrastructure maintainer | Digests, migrations, Keycloak secrets, readiness |
| S4 | Operator execution auth | Run the specified staging probe payload only |
| S5 | Final R3 operator decision | Approve/deny **this staging test** — never Forge workers or production |

Pre-run requires S1–S4; qualification requires S5 after actual evidence. Missing any slot ⇒ boundary remains **NOT APPROVED**.

### 6.1 Dedicated solo-founder synthetic profile only

The standard table is unchanged for all ordinary staging, production, customer/protected data and real provider paths. If every ADR-022 eligibility constraint is actually verified and the founder expressly selects the named profile, use this alternate review-evidence mapping for the *same* gates:

| Slot / tracker | Required evidence or human decision |
|---|---|
| S1 / AIO-121 | Founder human target decision for dedicated synthetic project/environment, distinct identities/network/data/state/evidence storage, enforceable hard cost/resources, window/expiry, rollback/restore owner and no production reach. [ADR-023](../adr/ADR-023-one-off-solo-staging-cost-target.md) is the sole, one-off private-packet cost-target exception; separately approve exact paid plan and cost uncertainty, hard resource/time/network and independently armed teardown. |
| S2 / AIO-122 | Two independent read-only Astra technical/security review records (distinct from each other and implementing run) for exact payload, SHAs/trees/digests, threats, ACL/RLS, isolation and rollback, with exact automated evidence and resolved blockers. Record AI model/run provenance and actual founder scope/residual-risk acceptance. Not a human independent reviewer signature. |
| S3 / AIO-123 | Founder may also be named human maintainer **only** with verified actual permission; record exact candidate/previous staging digest, migrations/rollback, reviewed profile identity, secret-manager/roles and actual Environments required protections. No existing provider protection weakened/bypassed. |
| S4 / AIO-124 | Verified founder human AUTHORIZED RUN / DENY on exact immutable payload, target, limits, window and review evidence, with actual platform required approvals/initiator evidence. For a GitHub Actions release, verified protected-main first-attempt founder dispatch plus genuine approval-history record binding exact environment/user/state and packet/plan/run identifiers before cloud authentication. No agent approval or impersonation. |
| S5 / AIO-124 | Founder human APPROVE/ DENY of bounded synthetic test after positive/negative/restore and rollback evidence; no release authorization. |

All these slots/evidence requirements remain mandatory. AIO-121's historical NOT APPROVED decision stands; the alternate path is not filled by this policy. No real external writes or live worker/connector execution, no remote node workloads, confidential data, secrets in evidence, production cutover, cost or provider settings change. If protection requires a second person or the dedicated configuration is unverified, stop and use the standard path or obtain separate explicit founder authorization for dedicated configuration review. Missing/changed payload, unresolved blocker, limit breach, failed/uncertain evidence or expired window ⇒ stop, preserve evidence and follow only the authorized rollback/cleanup; no blind retry. Disposable CI alone is not persistent staging proof.

Operator fill-in packet (actual human decisions and separately labeled review evidence):
[../.aion/evidence/AIO-121/staging-approval-packet.md](../.aion/evidence/AIO-121/staging-approval-packet.md)

## 7. Explicit non-authorizations

Until S1–S5 are complete and recorded:

- No production Keycloak cutover
- No Forge v0.3 worker enablement (AIO-111 / GE-001 remain independent gates)
- No inference that CI Keycloak green == staging interoperability
- No bypass of staging Environment protection for convenience; no weakening of existing staging or production settings under ADR-022

## 8. Mapping to Nov 9 packaging

| Brief action | This plan |
|---|---|
| Sentinel Identity — verified agent identity, delegated authority, revocation | §1 + §4.3 binding/actor revoke probes |
| Runtime + Data — durable execution evidence + tenant isolation | §4.2 evidence write/readback + negative cross-tenant |
| Secure Execution Layer — authorization-bound execution | Evidence contract mandatory on probes |
| Engineering dependency warning | Entire document — gates before production claims |

## Related

- [ADR-005](../adr/ADR-005-runtime-identity-plane.md)
- [secure-execution-layer-v1.md](secure-execution-layer-v1.md)
- [agent-identity-registry.md](agent-identity-registry.md)
- [../governance/human-gates.md](../governance/human-gates.md)
