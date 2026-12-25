# ADR-023: One-off isolated synthetic staging cost-target exception

- **Status:** Accepted design exception only; no paid creation, spending, staging run or provisioning authorized
- **Date:** 2026-12-24 (America/New_York)
- **Decision Owner:** Founder / CEO LOO
- **Related:** [ADR-022](ADR-022-solo-founder-governance.md), ADR-021; AIO-121–124

## Decision

The founder selected a cost-*target* design for **one** strictly time-limited,
isolated synthetic experiment under ADR-022's dedicated solo-founder profile.
Normal pay-as-you-go billing can exceed an alert target. For this one
specific test identified in the founder-controlled **private design packet**
only, the dollar ceiling requirement in ADR-022 §4 may be satisfied by a
recorded cost alert target and explicit acceptance of the provider's billing
uncertainty, subject to the remaining controls. This is not an enforceable
dollar maximum, guaranteed bill, credit limit or authorization to spend.
There is no general waiver or standing exception; ADR-022 remains unchanged
for every other run and environment.

The named project/region, proposed configuration, hard duration/resource
envelope, provisional cost forecast and alert target are recorded privately,
not in this public repository. Keep the packet and its integrity record in
authorized private evidence; do not publish project/account topology,
identifying limits, provider identifiers, credentials or private access links.
Before approving any actual paid run, review current provider pricing and
all applicable charge categories against that exact inventory. Record the
revised forecast, explain possible overrun (including delayed billing alerts,
provider scaling, cleanup lag and residual charges), and obtain the founder's
fresh human decision for the exact payload, cost uncertainty and boundaries.
A material change to the forecast, scope, target, resource or time envelope
requires new explicit review, not automatic continuation.

## Conditions that remain mandatory

- The test uses the single privately identified dedicated nonproduction
  project/environment and fixed short window. Zero real customer, personal,
  protected or proprietary data, including copied/masked production data.
  Distinct credentials, identities, state/evidence storage, DB and
  migration/app roles, verified private network, default-deny egress and no
  production reach. No live connector/worker/real provider mutation or
  remote/node workload; AION-NODE-001 remains inspection-only.
- Hard resource configuration/quotas, time/expiry and network boundaries
  remain required; a managed service may transiently exceed an instance
  setting, so do not confuse resource configuration with a guaranteed usage
  or spending cap. Independently verify enforceable bounds. Scope an exact
  immutable inventory and first-paid-resource-to-cleanup cutoff in the private
  packet; no growth, extension or repeated test under this exception.
- Pre-arm separately authorized, independently time-bound automatic
  teardown before paid creation, surviving a stopped CI session. Scope
  cleanup identity to the approved inventory; no broad delete, unrelated
  resources or shared billing configuration changes. Budget notifications
  can be delayed, so they are neither a hard cap nor the sole teardown
  mechanism. On unexpected spend, limit breach, failed/uncertain evidence or
  expiry, halt exercise/provisioning, begin authorized safe cleanup, verify
  residual resources/access/charges, and promptly notify the founder if any
  remain. No blind retries or hidden reruns.
- Keep exact candidate/previous staging rollback artifact, migration/ACL/RLS,
  restore, teardown and independently verified isolation requirements.
  Private identity-provider/JWKS interoperability must be independently
  proved before workload activation; no public binding, credential shortcut
  or auth fallback as a workaround.
- The existing hard-ceiling qualification path is unchanged. Do not
  represent a budget alert as an enforced dollar ceiling or fabricate
  `hard_spend_ceiling_verified=true`. A separate reviewed exception-specific
  qualification path must bind the exact private packet, permitted target,
  hard resource/time/network limits, cost-target acknowledgement and actual
  founder approvals; this ADR does not implement or enable it.
- ADR-022's two distinct Astra technical/security review evidence records,
  actual founder human operator/maintainer decisions, verified platform
  identity/permissions and required protection/approval history all remain
  mandatory. No human-signature substitution or provider bypass.
- Actual paid creation, provisioning, credential/settings changes and
  execution remain unapproved pending separate exact plan/window/price,
  cost-uncertainty, cleanup and rollback approval. Historical AIO-121 NOT
  APPROVED, AIO-122 security review, AIO-123 maintainer readiness and AIO-124
  actual operator authorization/result remain independent gates. GE-001,
  CRM-001, canonical lock and production/customer/protected-data and
  independent human controls remain intact.

The exception expires after the single separately approved test window, if
ever authorized. It cannot be reused, expanded or applied to any other
environment. This public policy records only the design choice and guardrails,
not the private run packet or an authorization to spend or execute.
