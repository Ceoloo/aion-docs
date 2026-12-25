# Phase 1 non-serving Runtime integration candidate — proposed review lock

**Status:** Review-only candidate; disposable CI qualified; not the platform contract lock, not a serving release, not approved for deployment.

**Recorded:** 2026-12-25 UTC (2026-12-24 ET). [Exact manifest](phase1-runtime-non-serving-review-lock.json) — 5,901 bytes, SHA-256 `d2f774fe256460b986f8b96d604bdb7228f648b71379f1622c894a09860064a4`. The manifest is preserved byte-for-byte from the integration review. See [ADR-021](../adr/ADR-021-sovereign-agent-platform-boundaries.md) for the accepted ownership boundary; its implementation and independent release gates remain open. The [existing platform contract lock record](platform-contract-lock.json), every consumer default pin and the serving-release records are untouched.

## Exact reviewed dependency set

| Component | Source SHA | Review |
|---|---|---|
| Runtime | `01aed552fc8a7bcfc1545aff21bbcd65ac06f82a` | [#79](https://github.com/Ceoloo/aion-runtime/pull/79), draft against architecture review branch #77, not main; incorporates #78 ACL work |
| Core, including Data's nested Core | `d609d96517e3fb0bf58f1876f12b1f4c9465b252` | [#39](https://github.com/Ceoloo/aion-core/pull/39) |
| Data, migrations 0001–0020 | `dc610fc1dd9190f26dac18ad009971f7d9271889` | [#32](https://github.com/Ceoloo/aion-data/pull/32) |
| Sentinel | `b2ff8d26e0a0c2ed3265bb72440f346fc15d80b7` | existing Runtime verifier pin, unchanged |
| Agent OS | `a6caa0a42162fcc55886854e7785de387c5641ac` | [#1](https://github.com/Ceoloo/AION-Agent-OS/pull/1), synthetic fixture only |

The Runtime PR source tree is `bf9a9d28aab5dd46ed6207633f56796958ddf304`. CI tested merge commit `11a50302d8eb8e3c779490e8182d3abf8b084214` with that identical tree (GitHub comparison shows zero changed files between the source and test merge). These refs are CI-only overrides; current defaults remain in place.

## Verified evidence

- [Core CI](https://github.com/Ceoloo/aion-core/actions/runs/51454225617) and [Data CI](https://github.com/Ceoloo/aion-data/actions/runs/51697236390): success on the listed exact source heads.
- [Runtime full verification](https://github.com/Ceoloo/aion-runtime/actions/runs/51698619610/job/159814326673): success, exact vendor refs including nested Core, migrations and synthetic proofs; all 20 schema-migration checksums and effective app ACL/RLS verified, missing/empty grants preflight.
- [Disposable PostgreSQL connector job](https://github.com/Ceoloo/aion-runtime/actions/runs/51698619610/job/159814327067): success, binding/reference and inert receipt replay/restart compatibility. A receipt is not dispatch or approval.
- [Runtime grants replay](https://github.com/Ceoloo/aion-runtime/actions/runs/51698619729/job/159814326785): success, five fixture replay cases including restricted immutable ledger access and retained migrator rights.
- [PR-only disposable image boot](https://github.com/Ceoloo/aion-runtime/actions/runs/51698619610/job/159815111049): success, migrations 0001–0020, exact checksum/ACL/RLS assertion, grants complete, readiness HTTP 200, matching tested source tree, packaging hygiene; fake CRM. [Publish job](https://github.com/Ceoloo/aion-runtime/actions/runs/51698619610/job/159815113271) skipped.

Tested **disposable** image manifest digest: `sha256:0d5729d2338e5fc8a3c862618c9de9173ae0bedfd7ea0ec53f86e427444f934c`; config digest: `sha256:0351fe3b70be098a83b35e4437f4fb64a103a5cca8c5885e4bb5851a58501bcd`. The ephemeral readiness response identified the test-merge SHA above, not a serving production Runtime. **No registry publication, no retained artifact verified, no retrievable registry digest reference.** The tested digest is evidence of that disposable build only; it is not an authorized staging or production image. No persistent staging, provider action or hardware dispatch was observed.

## Open review and release gates

- This is the Runtime/Core/Data/Sentinel/Agent OS integration candidate only. Products consumer compatibility and coherent platform-wide pin-lock qualification remain separate; Action Engine is read-only shadow. G0 is not complete. Recheck exact heads/tree identity and independent review before coordinated source integration; do not merge #79 merely to promote these CI-only overrides. No active pin-lock or release record change is approved by this manifest.
- [AIO-121](https://linear.app/aion-empire/issue/AIO-121/p0-forge-persistent-keycloak-staging-authorization-security-sign-offs) records **NOT APPROVED — HUMAN REVIEW REQUIRED**, even though the decision ticket is Done. [AIO-122](https://linear.app/aion-empire/issue/AIO-122/aio-121-security-approval-independently-review), [AIO-123](https://linear.app/aion-empire/issue/AIO-123/aio-121-maintainer-gate-confirm-isolated-gcp-keycloak-staging-target), and [AIO-124](https://linear.app/aion-empire/issue/AIO-124/aio-121-operator-authorization-approve-or-deny-exact-persistent) remain independent human security, authorized maintainer and named operator gates. No authorization by an automated review, disposable CI or this document.
- Obtain explicit nonproduction authorization before retaining a reviewed image at an immutable digest, proving the *same retained digest* and isolated target/credentials/network/DB; verify exact prior production artifact, post-migration old-image/new-schema restore and rollback compatibility. Source-level grant tests do not establish deployable rollback.
- UIF-003 model passes are not canonical dispatch implementation, provider reconciliation, real connector integration or production effects. Agent OS harness remains synthetic; AION-NODE-001 remains inspection-only. Protected data remains within the approved sovereign boundary.
- The [GE-001 candidate manifest](governed-execution-candidate.manifest.json), incident/cleanup exception, current [GE-001 checklist](../roadmap/governed-execution-certify.md), and [CRM-001 cutover gates](../roadmap/crm-001-cutover-sequence.md) remain authoritative and independent. GE-001 remains unverified; no new provider, data migration, source integration, release activation or real business write is authorized by this record.
