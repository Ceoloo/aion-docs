# AIO-121 Sentinel/Forge Staging Approval Packet

- **Parent:** [AIO-121](https://linear.app/aion-empire/issue/AIO-121/p0-forge-persistent-keycloak-staging-authorization-security-sign-offs)
- **Children:** [AIO-122](https://linear.app/aion-empire/issue/AIO-122) security · [AIO-123](https://linear.app/aion-empire/issue/AIO-123) maintainer · [AIO-124](https://linear.app/aion-empire/issue/AIO-124) operator
- **Plan:** [../../../architecture/sentinel-runtime-data-trust-boundary-verification.md](../../../architecture/sentinel-runtime-data-trust-boundary-verification.md)
- **Status:** **NOT APPROVED** — historical standard human slots S1–S5 not fulfilled; new alternate procedure below is not a completed approval
- **Updated:** 2026-11-10

No AI sign-off or human impersonation. CI Keycloak green ≠ persistent staging approval ≠ production. [ADR-022](../../../adr/ADR-022-solo-founder-governance.md) supplies an alternate reviewer-staffing procedure only for the separately verified named synthetic staging profile. This evidence packet remains historical NOT APPROVED; the blank standard slots are not retroactively filled.

## Technical evidence already available (CI / draft only)

| Artifact | Link | Classification |
|---|---|---|
| Runtime Forge audit-only bridge | [runtime#74](https://github.com/Ceoloo/aion-runtime/pull/74) | DRAFT |
| Real Keycloak interop suite | [runtime#75](https://github.com/Ceoloo/aion-runtime/pull/75) | DRAFT |
| Expanded CI Keycloak run | [actions/42413482981](https://github.com/Ceoloo/aion-runtime/actions/runs/42413482981) | CI-only |
| Sentinel bootstrap | [AION-SENTINEL#1](https://github.com/Ceoloo/AION-SENTINEL/pull/1) | DRAFT |
| Data migration 0016 | [aion-data#29](https://github.com/Ceoloo/aion-data/pull/29) | DRAFT |
| Data #30 raw pool risk | [aion-data#30](https://github.com/Ceoloo/aion-data/issues/30) | OPEN risk |
| Infra staging dispatch guard | [aion-infra#26](https://github.com/Ceoloo/aion-infra/pull/26) | OPEN — needs human merge approval |

## S1 — Operator staging target

| Field | Value |
|---|---|
| Nonprod GCP project ID | |
| Region | |
| Network / egress boundary | |
| Cost budget ceiling | |
| Synthetic tenant fixture | |
| Change window | |
| Rollback owner | |
| Decision | APPROVE TARGET / DENY |
| Operator name + time (America/New_York) | |

## S2 — Independent security reviewer (AIO-122)

| Field | Value |
|---|---|
| Reviewer name (must not be the deploying maintainer alone) | |
| SHAs reviewed (Sentinel / Data / Runtime / Infra) | |
| Findings / residuals (incl. Data #30, logout limits) | |
| Decision | APPROVE / DENY |
| Time (America/New_York) | |

## S3 — Maintainer gate (AIO-123)

| Field | Value |
|---|---|
| Maintainer name | |
| Staging Environment required reviewers confirmed | YES / NO |
| WIF SA principal (name only) | |
| Image digests + rollback digest | |
| Migrations 0015/0016 plan | |
| Keycloak issuer/realm/client (no secrets) | |
| Decision | READY / NOT READY |
| Time (America/New_York) | |

## S4 — Operator execution authorization (exact payload)

| Field | Value |
|---|---|
| Exact Runtime image ref | |
| Exact Infra workflow inputs | |
| Change ticket | AIO-121 |
| Probe plan §4.2–§4.4 acknowledged | YES / NO |
| Forge workers remain DISABLED | YES |
| Decision | AUTHORIZE RUN / DENY |
| Time (America/New_York) | |

## S5 — Final R3 operator decision

| Field | Value |
|---|---|
| Probe evidence pack link | |
| Positive + negative results | |
| Rollback drill result | |
| Decision | APPROVE STAGING TEST / DENY |
| Scope limit | Isolated staging trust-boundary only |
| Explicitly NOT authorized | Production · Forge workers · Hermes live scopes |
| Operator name + time (America/New_York) | |

## Merge / deploy order after S1–S3 (still needs S4 before apply)

1. Infra #26 (stop auto staging deploy) — only after cadence impact accepted
2. Sentinel PR → Data #29 → Runtime #74 → Runtime #75 (human merges)
3. Authorized migrator apply 0015/0016 on staging
4. Authorized staging probes with synthetic identities
5. Record S5; keep Forge workers OFF

Missing any slot ⇒ boundary remains **NOT APPROVED**.


## Optional ADR-022 dedicated synthetic staging packet — NOT APPROVED

**Profile:** `solo-founder-synthetic-staging-v1` (not existing staging or production). Use only for a newly scoped eligible exact run; do not rewrite/replace prior evidence. See [alternate verification slots](../../../architecture/sentinel-runtime-data-trust-boundary-verification.md#61-dedicated-solo-founder-synthetic-profile-only) and [ADR-022](../../../adr/ADR-022-solo-founder-governance.md). The standard independent-human procedure above remains in force outside this specifically approved profile.

| Required packet field (private evidence, no secret values) | Actual evidence / decision |
|---|---|
| S1 / AIO-121: dedicated project/environment/region/network, distinct service identity, separate DB and app/migrator, state/evidence storage, fixture tenant; synthetic-only proof; actual scope and no higher-tier reach | |
| Enforced total budget/currency/resource quota by default, automatic stop/cleanup, exact start/end UTC + local window, expiry/revoke plan; named allowlisted endpoints | |
| Only for [ADR-023](../../../adr/ADR-023-one-off-solo-staging-cost-target.md): reference the founder-controlled **private** one-off packet and integrity record, revised provider cost estimate/alert target and possible overrun, verified hard resource/time/network and independently armed teardown inventory and explicit later founder paid-run approval. Keep identifying details and private links out of public evidence. | |
| Exact reviewed repo/SHAs/trees and immutable candidate + trusted previous staging rollback digests, migration/ACL/RLS plan, restore/rollback procedure, stop triggers and responsible maintainer | |
| Exact packet/payload hash; explicit founder human target approval decision + actual identity/timestamp | |
| S2 / AIO-122: separate Astra technical reviewer session and model, time, exact evidence links/hashes, findings and blockers | |
| S2 / AIO-122: second Astra security reviewer session and model (distinct/no implementation), time, exact evidence links/hashes, threat, isolation/egress/rights and rollback findings | |
| Exact-head automated positive/negative/fail-closed and reproducibility/restore evidence; resolved blocking findings; bounded residual risk | |
| Explicit founder human acceptance of the review and scope/residuals (AI reviews are NOT independent human signatures) | |
| S3 / AIO-123: actual founder maintainer identity/permissions if combining roles; verified platform/Environment protection and distinct scoped identities; readiness decision/time | |
| S4 / AIO-124: actual human founder authorization on exact immutable payload/limits/window, and verified protected-main first-attempt founder initiator plus genuine required platform approval-history record (exact environment/user/state, packet/plan/run IDs); AUTHORIZED RUN / DENY + identity/time | |
| S5 / AIO-124: actual staging probe evidence, boundary and rollback outcomes, spend/window/cleanup; founder APPROVE ISOLATED TEST / DENY + identity/time | |

No actual dedicated environment, target, credential, spend or run is approved here. S1–S4 and evidence must be complete **before** a specific execution; S5 is post-test qualification only. Any missing, changed, expired or unverified field, failed guard, unresolved block or platform restriction halts the run; no self-approval, policy/settings bypass, credential impersonation, hidden rerun or automatic fallback. Actual provider permissions and required protected Environment reviews remain mandatory. Real customer/protected/copied production data, production release, Forge workers, Hermes live scopes, real connector/provider dispatch and remote node workloads are explicitly excluded. GE-001 / CRM-001 and release-set gates remain independent. AI technical/security review is evidence, not human reviewer signature.
