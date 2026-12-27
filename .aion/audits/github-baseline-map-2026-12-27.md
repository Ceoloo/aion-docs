# GitHub baseline map (2026-12-27)

- **Issue:** AIO-141
- **Observed:** 2026-12-27 20:01 to 20:03 (UTC), from the GitHub REST API
- **Companion:** [Twenty retirement manifest](twenty-retirement-manifest-2026-12-27.md)
- **Status:** snapshot for review. It approves nothing, ratifies no pin set, and authorizes no merge, release or deployment.

SHAs and states go out of date as soon as someone pushes. Re-read them before acting. Other work was under way at the same time: Core 42 and 43, Data 39 and Runtime 90 opened while this was being written. The pull request that adds this file is not listed. A private companion map covers private repositories; they are left out here.

## 1. What needs attention

1. **There is no single contract surface.** The canonical lock and Products name one Core commit, Runtime and Data a second, and the Phase 1 review lock a third. See [section 4](#4-cross-repository-pins).
2. **Two default pins are not on their repository's `main`.** Runtime and Data pin Core `7eca6a20`, and Runtime pins Sentinel `b2ff8d26`. Only side branches hold them. Deleting those branches could break clean builds.
3. **An Accepted ADR still says Twenty is the primary CRM.** [ADR-019](../../adr/ADR-019-crm-soe-ownership-path.md) conflicts with AIO-143, and three open Docs PRs build on it.
4. **Any merge to Infra `main` starts the staging deploy workflow.** The [current workflow](https://github.com/Ceoloo/aion-infra/blob/91aa7aa5d83fb9bd2cdb0669693f25b3192b547c/.github/workflows/deploy-gcp.yml) runs on push and skips the staging job only while its cloud variables are unset. Infra 26 would limit that job to a manual run.
5. **Runtime 86 and 88 conflict with each other** in `package.json` and `src/gateway.ts`, and 86 already conflicts with `main`. Runtime 89 inherits both, and 90 conflicts with 88 too.
6. **Data 39 adds CRM tables that ADR-019 still blocks.** ADR-019 forbids CRM entity tables in `aion-data` until a follow-up ADR. See D1 in [section 5](#5-suggested-review-order).

## 2. Repositories

### Read through the API

| Repository | Default branch | SHA | Commit date (UTC) | Latest CI on that SHA |
|---|---|---|---|---|
| [aion-core](https://github.com/Ceoloo/aion-core) | `main` | `696c16ab20c748f57c1d60e650f1d75f790695c8` | 2026-11-10 19:07 | [CI](https://github.com/Ceoloo/aion-core/actions/runs/42882048645): success |
| [aion-data](https://github.com/Ceoloo/aion-data) | `main` | `218379d918a2efade5755f15915da4fd04bc1fbd` | 2026-12-27 01:14 | [CI](https://github.com/Ceoloo/aion-data/actions/runs/52036650813): success |
| [aion-runtime](https://github.com/Ceoloo/aion-runtime) | `main` | `2f6245a79d66fc4832d453104f70d85cc567b2ec` | 2026-12-27 04:45 | [CI](https://github.com/Ceoloo/aion-runtime/actions/runs/52058517337): success |
| [aion-infra](https://github.com/Ceoloo/aion-infra) | `main` | `91aa7aa5d83fb9bd2cdb0669693f25b3192b547c` | 2026-12-25 01:45 | [deploy](https://github.com/Ceoloo/aion-infra/actions/runs/51704015719): success; [validate](https://github.com/Ceoloo/aion-infra/actions/runs/51704015658): success (its deploy jobs skip while cloud variables are unset) |
| [AION-SENTINEL](https://github.com/Ceoloo/AION-SENTINEL) | `main` | `bfcff381602e5a8ae11d5e9a2ab88b466d7cd801` | 2026-11-06 23:55 | None. No workflow on `main` |
| [aion-docs](https://github.com/Ceoloo/aion-docs) | `main` | `05b93d637051a304ab881ef4de7155c5df4b8150` | 2026-12-27 09:45 | None. No workflow on `main` |

`aion-docs` and `AION-SENTINEL` have no workflow on `main`, so they have no CI result there. Sentinel `main` holds only its initial commit; all of its code is in open PRs.

### Public, but not enabled for this session

The API refused these. The SHA is from a local clone and matched `git ls-remote` the same day. Their PRs, CI and branch rules were **not checked**.

| Repository | Default branch SHA | Core, Data or Runtime pin found |
|---|---|---|
| [aion-products](https://github.com/Ceoloo/aion-products) | `568211d2c0bd51129f964440ffa81603d2db1bfc` | Core `52ecf40b` |
| [aion-action-engine](https://github.com/Ceoloo/aion-action-engine) | `101f9c5481f062fdb314207057d89395c8df66e0` | None found |
| [aion-security](https://github.com/Ceoloo/aion-security) | `cc551f98837161e62ddf88b30a58868174229e44` | None found |
| [aion-workspace](https://github.com/Ceoloo/aion-workspace) | `de9f44dc68b4efbe250f4619aa856096991ff966` | None found |
| [aion-desks](https://github.com/Ceoloo/aion-desks) | `2682acabb95a607ee15497fb01238c9860d7713f` | None found |
| [aion-forge](https://github.com/Ceoloo/aion-forge) | `f9869837f7e1c230430f3170dd746eee020c5a15` | None found |
| [AION-Agent-OS](https://github.com/Ceoloo/AION-Agent-OS) | `70c908a304ee8d0d8e54a51dda449524ebb6a018` | None found |
| [aion-growth-funnel](https://github.com/Ceoloo/aion-growth-funnel) | `3b1d8b11384845cc1a9e73afb44f224111d273e3` | None found |
| [AION-Launchpad-](https://github.com/Ceoloo/AION-Launchpad-) | `37989e8a8a1c9e65906137039f89f503fc0b915a` | None found |
| [AION-Opportunity-Builder](https://github.com/Ceoloo/AION-Opportunity-Builder) | `31748ca5a048ed44dec272c9f354d4b766922a8d` | None found |
| [AION-Wealth-OS](https://github.com/Ceoloo/AION-Wealth-OS) | `3c0ab8e161201dc5adf4bd93014b5fc108b69fdf` | None found |

`python-foundations` and the public repositories in the legacy `AION-Sys` organization were not checked. [Legacy rules](../../legacy/README.md) still apply to `AION-Sys`.

## 3. Open pull requests

How to read the tables:

- **GitHub merge state** is measured against the PR's own base. `clean` can still conflict with `main` when the base is another branch. `behind` means the base has moved. `blocked` means a branch rule is not met.
- **CI on head** leaves out the CodeRabbit status. A skipped job is not a pass.
- **Test merge into `main`** is a local `git merge-tree` run on scratch clones. Nothing was merged or pushed. It finds text conflicts only, not conflicts in meaning.

### aion-core

| PR | What | Base | Head | State | GitHub merge state | CI on head | Test merge into `main` |
|---|---|---|---|---|---|---|---|
| [43](https://github.com/Ceoloo/aion-core/pull/43) | feat(contracts): Sentinel action foundations, unwired (AIO-169, 171, 172, 174) | `feat/sentinel-authority-contracts` | `dbe6a95ccb3995bae69264125a4eb5a7120bda59` | draft | clean | 1 passed ([run](https://github.com/Ceoloo/aion-core/actions/runs/52163422790)) | clean |
| [42](https://github.com/Ceoloo/aion-core/pull/42) | feat(contracts): model routing contract, registry and provider port, unwired (AIO-150) | `main` | `d85a4c6ff32cf1336b18783e8d28d3e54356b87a` | draft | clean | 1 passed ([run](https://github.com/Ceoloo/aion-core/actions/runs/52162531470)) | clean |
| [41](https://github.com/Ceoloo/aion-core/pull/41) | feat(contracts): provider-neutral CRM connector contract (AIO-143) | `main` | `eda1fdbdec38497a2a1ce596e63ed461ca8664be` | draft | clean | 1 passed ([run](https://github.com/Ceoloo/aion-core/actions/runs/52101180863)) | clean |
| [40](https://github.com/Ceoloo/aion-core/pull/40) | feat(contracts): Sentinel authority foundations, unwired (AIO-166, 167, 168, 170) | `main` | `bffd7a94f79e3d994c742924bc7badcdaf746686` | draft | clean | 1 passed ([run](https://github.com/Ceoloo/aion-core/actions/runs/52101145077)) | clean |
| [39](https://github.com/Ceoloo/aion-core/pull/39) | Implementation candidate: sovereign platform consolidation | `main` | `d609d96517e3fb0bf58f1876f12b1f4c9465b252` | draft | clean | 1 passed ([run](https://github.com/Ceoloo/aion-core/actions/runs/51454225617)) | clean |
| [36](https://github.com/Ceoloo/aion-core/pull/36) | feat(AIO-10): additive canonical control-plane entity schemas v1 (types only) | `main` | `1201e7459b7676c1fb1a7d90612175f5a77c125c` | draft | clean | 1 passed ([run](https://github.com/Ceoloo/aion-core/actions/runs/41343281608)) | clean |
| [18](https://github.com/Ceoloo/aion-core/pull/18) | feat(catalog): crm.location.read for live GHL location GET | `cursor/execution-object-agent-identity-6743` | `cc2c6aa3278bb8063d658724e8da91d39bc4a6a1` | draft | clean | 1 passed ([run](https://github.com/Ceoloo/aion-core/actions/runs/34188774086)) | conflict: 11 files |

- 36, 39, 40 and 41 merge together without text conflicts (tested in the order 39, 41, 40, 36).
- 42 conflicts with 41 and 40 in `src/index.ts`, with 41 also in `docs/architecture.md` and `src/ports/index.ts`, and with 36 in `src/contracts/index.ts`. It is clean with 39.
- Stack: `main` ← 40 ← 43. 43 is clean with 36, 39 and 41, and conflicts with 42 in `src/index.ts`.
- 36, 40 and 41 all add exports to `src/contracts/index.ts`. 36 and 41 each define a customer and an opportunity with different shapes, and their id prefixes differ (41 accepts both). 36's agent entity and 40's identity registry also both describe agents.
- 18 targets a September branch that never reached `main`.

### aion-data

| PR | What | Base | Head | State | GitHub merge state | CI on head | Test merge into `main` |
|---|---|---|---|---|---|---|---|
| [39](https://github.com/Ceoloo/aion-data/pull/39) | Add shared CRM, calendar and conversation records | `main` | `bee42ee2f17b70b1221e53720c58033a7c2e68d1` | draft | clean | 3 passed ([run](https://github.com/Ceoloo/aion-data/actions/runs/52163392095)) | clean |
| [38](https://github.com/Ceoloo/aion-data/pull/38) | Stop a tenant outliving its database connection checkout | `main` | `c6ad57e40556e01154a9d438bf3361c247618738` | draft | clean | 3 passed ([run](https://github.com/Ceoloo/aion-data/actions/runs/52100329788)) | clean |
| [33](https://github.com/Ceoloo/aion-data/pull/33) | Draft: disposable operator session and encrypted token vault | `main` | `8616ececdc866037f68732d930fa1fc8fbbeeb60` | ready | dirty | 3 passed ([run](https://github.com/Ceoloo/aion-data/actions/runs/51944194496)) | conflict: `scripts/test-combined-schema.mjs`, `tests/migrations/legacy-lineage.test.ts` |
| [1](https://github.com/Ceoloo/aion-data/pull/1) | Persist Revenue Copilot active checkpoints and atomic finalization | `main` | `c8e7e9cffb15595ae83b065a3394b5ae81062b50` | ready | dirty | 1 passed ([run](https://github.com/Ceoloo/aion-data/actions/runs/34000042234)) | conflict: `src/index.ts`, `src/repositories/postgres-revenue-session-repository.ts`, `tests/repositories/revenue-session-repository.test.ts`, `tests/setup/test-db.ts` |

- 38 and 33 both edit `src/index.ts`, but the test-merge conflicts are the same two files that 33 already has with `main`.
- 33's own description says to hold it.
- 39 was updated during this check. Its first head, `3ba67e07`, [failed](https://github.com/Ceoloo/aion-data/actions/runs/52162893093) both "Combined schema upgrade" jobs. The table shows the newer head. It merges cleanly with 38. It conflicts with 33 in the same two files.
- 39 and Core 41 both describe AION-owned customer records. This map does not compare their shapes.

### aion-runtime

| PR | What | Base | Head | State | GitHub merge state | CI on head | Test merge into `main` |
|---|---|---|---|---|---|---|---|
| [90](https://github.com/Ceoloo/aion-runtime/pull/90) | Add shared CRM records routes, off by default | `feat/music-label` | `903dd8d521a49273afddbe95c2e81ed669ae0511` | draft | clean | 5 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/52162894700), [run](https://github.com/Ceoloo/aion-runtime/actions/runs/52162894601)) | clean |
| [89](https://github.com/Ceoloo/aion-runtime/pull/89) | IAN: one governed path to a local model, off by default | `feat/music-label` | `293a11e713d446b831b5c1710dcd07b5c12c48fb` | draft | clean | 4 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/52096786108)) | conflict: `package.json` |
| [88](https://github.com/Ceoloo/aion-runtime/pull/88) | Keep tenants apart on every route | `main` | `5c2bf49ea2b7ff4454b524dc93088e0eb74f3ea6` | draft | clean | 4 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/52059147437)) | clean |
| [86](https://github.com/Ceoloo/aion-runtime/pull/86) | Add shared Music Label records and an own-agent assistant | `chore/pin-data-main` | `b5ad514eaec6605c8bd76707a81d4d8a663311c8` | draft | clean | 5 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/52037158568), [run](https://github.com/Ceoloo/aion-runtime/actions/runs/52037158561)) | conflict: `package.json` |
| [84](https://github.com/Ceoloo/aion-runtime/pull/84) | chore(deps): pin Data main (ade6820), adding migrations 0016-0020 and 0022-0024 | `main` | `5ac0e231aaa67d457823ccd3c5e6caa845712720` | draft | clean | 4 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/52037156588)) | clean |
| [82](https://github.com/Ceoloo/aion-runtime/pull/82) | Review: confined disposable Assistant operator read profiles | `review/factory-receipt-conformance` | `d39cbf645dfc0aae76721555b3d4297e7b50aaa0` | ready | clean | 5 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/51947071758)) | clean |
| [75](https://github.com/Ceoloo/aion-runtime/pull/75) | AIO-73 staging proof — real Keycloak HTTPS/JWKS interoperability + security evidence | `feat/forge-runtime-trust-boundary-73` | `7140fb31ac339895cf3cfcf0ef5affca0a17f95a` | draft | clean | 3 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/42413482981)) | conflict: `.github/workflows/ci.yml`, `package.json` |
| [74](https://github.com/Ceoloo/aion-runtime/pull/74) | AIO-FORGE-73 — Sentinel-signed Runtime identity and Data-backed append-only audit bridge | `main` | `3f63c68640a85e7ae00588e2fddd6e4577a6733b` | draft | dirty | 2 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/42407872877)) | conflict: `package.json` |
| [69](https://github.com/Ceoloo/aion-runtime/pull/69) | feat(crm): Gate C Twenty live scaffolding + protected-hash denylist | `main` | `280826772d54d52ed3bd59e586299a944d087690` | ready | clean | 2 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/51695518462)) | clean |
| [68](https://github.com/Ceoloo/aion-runtime/pull/68) | Security: isolate open gateway and block browser/rebinding requests | `main` | `0f6baab49424bac2827608cd916adba8492a04f3` | draft | dirty | 1 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-runtime/actions/runs/40633580976)) | conflict: `.github/workflows/ci.yml`, `README.md`, `package.json`, `src/server.ts` |

Stacks:

- `main` ← 84 ← 86, then 89 and 90 side by side on 86. 86 contains 84; 89 and 90 each contain both.
- 90 pins the first head of Data 39, not the current one, and needs a new pin after 39 merges. 90 has also merged `main` in, so it no longer has 86's conflict.
- `main` ← 74 ← 75.
- 82 is based on the branch of Runtime 81, which has merged. That base holds nothing beyond `main`, so 82 can be retargeted to `main`.

Conflicts beyond those with `main`: 88 with 86 and 89 (`package.json`, `src/gateway.ts`); 88 with 90 (`src/gateway.ts`); 82 with 86, 89 and 90 (`src/config.ts`, `src/control-plane.ts`); 89 with 90 (`src/config.ts`, `src/control-plane.ts`, `src/gateway.ts`). 84 and 88 merge cleanly together.

### aion-infra

| PR | What | Base | Head | State | GitHub merge state | CI on head | Test merge into `main` |
|---|---|---|---|---|---|---|---|
| [32](https://github.com/Ceoloo/aion-infra/pull/32) | Give Google Cloud Runtime the database certificate authority and name | `main` | `de713a0a28f88d45d110ece63332d24889fb9f8a` | draft | blocked | 5 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-infra/actions/runs/51993434146)) | clean |
| [31](https://github.com/Ceoloo/aion-infra/pull/31) | Draft isolated solo synthetic bootstrap roots (schema review only) | `main` | `371e2bdd76ef6c3a4180bc2f802990094f51ba1b` | draft | blocked | 6 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-infra/actions/runs/51710653598), [run](https://github.com/Ceoloo/aion-infra/actions/runs/51710653563)) | clean |
| [29](https://github.com/Ceoloo/aion-infra/pull/29) | Draft: ADR-022 solo-founder synthetic staging qualification only | `integration/reviewed-staging-digest-plan` | `aedf2a4a1553d3054d714c5d4d22d0ad2710c572` | draft | clean | 5 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-infra/actions/runs/51703223940)) | conflict: `.github/workflows/validate.yml`, `docs/solo-staging-qualification.md` |
| [28](https://github.com/Ceoloo/aion-infra/pull/28) | Draft: exact-digest and privately reviewed saved-plan staging release guard | `feat/gated-staging-identity-authorization` | `db2d85d2904bf8b9419608952e3079bc43f77d0b` | draft | clean | 5 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-infra/actions/runs/51700294692)) | conflict: `.github/workflows/validate.yml` |
| [27](https://github.com/Ceoloo/aion-infra/pull/27) | Implementation candidate: sovereign platform consolidation | `main` | `d92d9ed70f7cd172e7f1f4f61502ce802d02a861` | draft | behind | 5 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-infra/actions/runs/51454019323), [run](https://github.com/Ceoloo/aion-infra/actions/runs/51454019110)) | clean |
| [26](https://github.com/Ceoloo/aion-infra/pull/26) | Security: stop automatic GCP staging deploys until explicit approved dispatch (AIO-121) | `main` | `ba7f29fa7f50130ac91f7dbdd73f4da37b08a6e3` | draft | behind | 4 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-infra/actions/runs/42414287796)) | clean |
| [20](https://github.com/Ceoloo/aion-infra/pull/20) | Gate runtime rollback on migrated-schema compatibility | `main` | `188dbb4b60fbd65187dc34f15cc3d0ce92c30593` | draft | dirty | 5 passed, 1 skipped ([run](https://github.com/Ceoloo/aion-infra/actions/runs/51695202893)) | conflict: `.github/workflows/validate.yml` |

Stack: `main` ← 26 ← 28 ← 29. 28 contains 26, and 29 contains both.

- 26 merges cleanly alone. 28 then conflicts with `main` in `validate.yml`.
- 29's qualification workflow, script and tests are already identical on `main` through Infra 30. What remains is 28's content and small differences in two files.
- 27 shares no file with 26 or 28. 26, 27, 32 and 31 merge together cleanly in that order.

### AION-SENTINEL

| PR | What | Base | Head | State | GitHub merge state | CI on head | Test merge into `main` |
|---|---|---|---|---|---|---|---|
| [7](https://github.com/Ceoloo/AION-SENTINEL/pull/7) | Review: trusted transport for fixed remote JWKS | `feat/sentinel-foundation-v0` | `36499a6c9421cc3b1a6b3f66252de4594274b347` | draft | clean | 1 passed ([run](https://github.com/Ceoloo/AION-SENTINEL/actions/runs/51708985142)) | clean |
| [6](https://github.com/Ceoloo/AION-SENTINEL/pull/6) | Architecture: sovereign agent platform consolidation | `main` | `8ee5b01417625c186cd39b98f97b7724180cd4f0` | draft | clean | No CI run | clean |
| [1](https://github.com/Ceoloo/AION-SENTINEL/pull/1) | feat: bootstrap Sentinel + pinned Cloudflare audit baseline | `main` | `5edfdb9e4abed26885010a5eb5e2ad9bc5547e9d` | draft | clean | 1 passed ([run](https://github.com/Ceoloo/AION-SENTINEL/actions/runs/42320290199)) | clean |

Stack: `main` ← 1 ← 7.

### aion-docs

| PR | What | Base | Head | State | GitHub merge state | CI on head | Test merge into `main` |
|---|---|---|---|---|---|---|---|
| [128](https://github.com/Ceoloo/aion-docs/pull/128) | docs(architecture): propose NCI authority, evidence and release-gate contracts (AIO-153, AIO-156, AIO-159) | `main` | `d5102071e23a105ed6b3951b3060c760bdcdae55` | draft | clean | No CI run | clean |
| [127](https://github.com/Ceoloo/aion-docs/pull/127) | docs(offers): CAN-SPAM outreach kit and consent-first referral path (AIO-96) | `docs/data-audit-delivery-kit` | `af61813092b59fc51d97bf96a4a1810a4199eb75` | draft | clean | No CI run | clean |
| [126](https://github.com/Ceoloo/aion-docs/pull/126) | docs(offers): data audit delivery kit (AIO-93, AIO-95, AIO-97, AIO-98) | `main` | `f1169005ddda03284eb9a4a41bad426474b99018` | draft | clean | No CI run | clean |
| [125](https://github.com/Ceoloo/aion-docs/pull/125) | AION OS Commercialization Audit V1 — canonical product and release roadmap | `main` | `54865c980a70782b0dd0d3948268c71e9d95d6ff` | ready | clean | No CI run | clean |
| [118](https://github.com/Ceoloo/aion-docs/pull/118) | docs: proposed Phase 1 non-serving Runtime integration review lock | `main` | `aec4608b77c37bb85b82c22ba7a0e2abd1a31cf6` | draft | clean | No CI run | clean |
| [111](https://github.com/Ceoloo/aion-docs/pull/111) | docs(crm-001): Gate B PASS evidence + Gate D sign-off checklist | `main` | `94a833545ba460d78b8f6f9c19cbfd04fdbe2ab7` | ready | dirty | No CI run | conflict: `roadmap/crm-001-cutover-sequence.md` |
| [109](https://github.com/Ceoloo/aion-docs/pull/109) | Security: make untrusted-model boundaries a core building pillar | `main` | `86decdb35b834c7b09aa1875a46ae454298ad72b` | draft | clean | No CI run | clean |
| [107](https://github.com/Ceoloo/aion-docs/pull/107) | docs(GE-001): re-scope GE-001 to Twenty after CRM-001 Gate D | `main` | `83e96fdd567710b34836ea8dea505d8b0ab6ac1b` | ready | dirty | No CI run | conflict: `roadmap/crm-001-cutover-sequence.md` |
| [106](https://github.com/Ceoloo/aion-docs/pull/106) | docs(adr): propose ADR-020 canonical CRM domain | `main` | `365b8ac33d5679cc08172dbd345a37cadc7356f2` | draft | dirty | No CI run | conflict: `adr/README.md` |
| [99](https://github.com/Ceoloo/aion-docs/pull/99) | docs(release): record Runtime deployment provenance | `main` | `6542a884c60f3b67bb6801dc49c5c684c21b193c` | draft | clean | No CI run | clean |
| [95](https://github.com/Ceoloo/aion-docs/pull/95) | Proposal: AION Grok Autonomy v1.1 — scoped autopublishing and one-click approval loops | `main` | `55cb09650887a585e0fc7c358ec2752aaf2e18c7` | draft | clean | No CI run | clean |
| [94](https://github.com/Ceoloo/aion-docs/pull/94) | docs(strategy): adopt AION Universe north star with gated expansion | `main` | `a82436cee7d6bb011e28aceff502ba00463a390f` | draft | dirty | No CI run | conflict: `strategy/aion-universe-ecosystem-charter.md` |
| [93](https://github.com/Ceoloo/aion-docs/pull/93) | docs: ERP.ai inspiration for AION modular Business OS | `main` | `be2805b19adc9a119afaa746d51d45e3da18ae6b` | draft | clean | No CI run | clean |
| [92](https://github.com/Ceoloo/aion-docs/pull/92) | docs: evaluate Perplexity SPACE as a governed AION microVM substrate | `main` | `be59ef7433d2435a5b7f80851efd8bf093c172e9` | draft | clean | No CI run | clean |
| [91](https://github.com/Ceoloo/aion-docs/pull/91) | docs: Cloudroom execution-host reference and gated AION implementation plan | `main` | `a52d157f5668e3f29b8f59beaeb39da435493900` | draft | clean | No CI run | clean |
| [57](https://github.com/Ceoloo/aion-docs/pull/57) | docs: ratify composability ADRs 005–008 and sync dependency rules | `main` | `62c1f83c498ca2a0668d930028af8c586058e747` | ready | dirty | No CI run | conflict: `adr/README.md`, `architecture/README.md`, `repositories/README.md`, `repositories/dependency-rules.md` |
| [46](https://github.com/Ceoloo/aion-docs/pull/46) | docs(ops): production go-live checklist for OL-001 M001 | `main` | `50140db83476b127d37fea5e09a4981e597d577a` | draft | dirty | No CI run | conflict: `roadmap/README.md`, `roadmap/ghl-readonly-governed-write.md`, `roadmap/production-golive.md` |
| [44](https://github.com/Ceoloo/aion-docs/pull/44) | docs(ol-001): record the M001 live start (title shortened) | `cursor/execution-object-agent-identity-6743` | `aafe20d0335b18bb1881466824aedffc492bf974` | ready | clean | No CI run | conflict: 9 files |
| [43](https://github.com/Ceoloo/aion-docs/pull/43) | docs(ops): production rollout blockers status | `cursor/execution-object-agent-identity-6743` | `6a8473f5491fc41a680a40208f9d789751898e85` | draft | clean | No CI run | conflict: 9 files |
| [42](https://github.com/Ceoloo/aion-docs/pull/42) | docs(ghl): capability matrix — model is the OL-001 blocker | `cursor/execution-object-agent-identity-6743` | `6b6d3a7708f76ee048aad4e7462868ae6b2794e6` | draft | clean | No CI run | conflict: 9 files |
| [41](https://github.com/Ceoloo/aion-docs/pull/41) | docs(ghl): capability matrix + resolve OL-001 status merge | `cursor/execution-object-agent-identity-6743` | `2076c4f978e89035f4e205f5fc6bb5a121d24ec6` | ready | clean | No CI run | conflict: 9 files |
| [39](https://github.com/Ceoloo/aion-docs/pull/39) | docs(pre-ol): inspect findings + live governance proof; GHL gate next | `cursor/execution-object-agent-identity-6743` | `66a19617cf2ad1c930b523b6b12c124fa0a2f679` | ready | clean | No CI run | conflict: 9 files |
| [9](https://github.com/Ceoloo/aion-docs/pull/9) | release: execution-platform-v0.1.0 freeze evidence + guarantees | `cursor/execution-object-agent-identity-6743` | `a06eae21f196c1188b32c5ac2b1352027f702718` | ready | clean | No CI run | conflict: 9 files |

Stack: `main` ← 126 ← 127. No CI exists in this repository, so nothing checks links, JSON or ADR numbers.

- **107 and 111** conflict with `main` and with each other in the same file, `roadmap/crm-001-cutover-sequence.md`.
- **99 and 107** share four files but merge together cleanly.
- **106** proposes an ADR-020. That number is already used by [aion-security ownership](../../adr/ADR-020-aion-security-repo-ownership.md), so it needs a new one. Core 41 calls the draft "ADR-020" too.
- **57** proposes ADR-005 to ADR-008. All four numbers are already used on `main` for other decisions.
- **9 and 41** change no files. **9, 39, 41, 42, 43 and 44** target a September branch that never reached `main`.

### Open GitHub issues

Data [30](https://github.com/Ceoloo/aion-data/issues/30); Runtime [71](https://github.com/Ceoloo/aion-runtime/issues/71) and [73](https://github.com/Ceoloo/aion-runtime/issues/73); Sentinel [3](https://github.com/Ceoloo/AION-SENTINEL/issues/3), [4](https://github.com/Ceoloo/AION-SENTINEL/issues/4) and [5](https://github.com/Ceoloo/AION-SENTINEL/issues/5). Core, Docs and Infra have none.

## 4. Cross-repository pins

[Dependency rules](../../repositories/dependency-rules.md#one-contract-surface-pin-lock) require one Core commit everywhere and a matching Data commit in Runtime.

| Where | Core | Data | Sentinel |
|---|---|---|---|
| [Canonical lock](../../releases/platform-contract-lock.json), status "proposed", recorded 2026-09-26 | `52ecf40b` | `5da145ae` (13 migrations) | none |
| [Runtime `main`](https://github.com/Ceoloo/aion-runtime/blob/2f6245a79d66fc4832d453104f70d85cc567b2ec/scripts/setup-deps.mjs) default | `7eca6a20` | `66f7f9cc` (15) | `b2ff8d26` |
| [Data `main`](https://github.com/Ceoloo/aion-data/blob/218379d918a2efade5755f15915da4fd04bc1fbd/scripts/setup-core.mjs) default | `7eca6a20` | itself (24) | none |
| [Products `main`](https://github.com/Ceoloo/aion-products/blob/568211d2c0bd51129f964440ffa81603d2db1bfc/scripts/setup-core.sh) | `52ecf40b` | none | none |
| [Data CI](https://github.com/Ceoloo/aion-data/blob/218379d918a2efade5755f15915da4fd04bc1fbd/.github/workflows/ci.yml), test only | `7eca6a20` and `d609d965` | | |
| [Runtime CI](https://github.com/Ceoloo/aion-runtime/blob/2f6245a79d66fc4832d453104f70d85cc567b2ec/.github/workflows/ci.yml), test-only candidate jobs | `7eca6a20` | `2a759744` (22) | `36499a6c` |
| Runtime 84 | `7eca6a20` | `ade68200` (23) | `b2ff8d26` |
| Runtime 86 and 89 | `7eca6a20` | `218379d9` (24) | `b2ff8d26` |
| Runtime 90 | `7eca6a20` | `3ba67e07` (25) | `b2ff8d26` |
| Runtime 74 and 75 | `7eca6a20` | `d0906cf9` (16) | `b2ff8d26` |
| Docs 118 review lock | `d609d965` | `dc610fc1` (20) | `b2ff8d26` |
| [GE-001 candidate manifest](../../releases/governed-execution-candidate.manifest.json), 2026-09-28 | `52ecf40b` | `5da145ae` (13) | none |

Full SHAs for the pins above:

| Pin | Full SHA | On its `main`? |
|---|---|---|
| Core `52ecf40b` | `52ecf40b860ec9e32fe62c3fc8a8252c5ad17157` | Yes, 8 commits behind |
| Core `7eca6a20` | `7eca6a208224fda0de00e8549ba73d3542b2f2bb` | **No.** Held by `cursor/aio-47-continuous-assurance-a6f8` |
| Core `d609d965` | `d609d96517e3fb0bf58f1876f12b1f4c9465b252` | No. It is the head of Core 39 |
| Data `5da145ae` | `5da145ae74ea5fa1a6e8deccc129d2f9574f4bc4` | Yes |
| Data `66f7f9cc` | `66f7f9cc5c9ad544073a789342d6fe8b32947582` | Yes, 20 commits behind |
| Data `d0906cf9` | `d0906cf9aedb3975a5fec0c29185ad0e773db0c6` | Yes |
| Data `dc610fc1` | `dc610fc1dd9190f26dac18ad009971f7d9271889` | Yes |
| Data `2a759744` | `2a759744ad5a7dbb0ae04673b25e22f2cdf2f3e9` | Yes |
| Data `ade68200` | `ade68200ee2c1d27065f61dd3410bade49abbaaa` | Yes |
| Data `218379d9` | `218379d918a2efade5755f15915da4fd04bc1fbd` | Yes, it is `main` |
| Data `3ba67e07` | `3ba67e0776920b6c3bbe6c7efdf53332863dfb74` | No. It is an earlier commit of Data 39 |
| Sentinel `b2ff8d26` | `b2ff8d26e0a0c2ed3265bb72440f346fc15d80b7` | **No.** Held by the Sentinel 1 and 7 branches |
| Sentinel `36499a6c` | `36499a6c9421cc3b1a6b3f66252de4594274b347` | No. It is the head of Sentinel 7 |

Where they disagree:

- **Core, Products against Runtime and Data.** Runtime's setup script says its pin must equal the Products pin. It does not.
- **Core `7eca6a20` has an easy replacement.** Its file tree is identical to `6ba12ace604055b1f98d9f12a737059e609b8c44`, which is on Core `main`. Moving the pin there would change no source. Core `main` is three more commits ahead.
- **Lock against everything current.** Only Products still matches it.
- **Docs 118 has been overtaken.** It names Runtime `01aed552`. That PR moved on and merged at a [different head](https://github.com/Ceoloo/aion-runtime/pull/79), and Data has since gained four migrations.

## 5. Suggested review order

This is a suggestion about order, not a view on whether anything should merge. PRs whose authors say "hold" keep that status. Two owner decisions come first because they change what several PRs should say:

- **D1:** record that Twenty is optional, by a new ADR that supersedes part of ADR-019, and say whether AION's own CRM records may live in `aion-data`.
- **D2:** choose one Core, Data and Sentinel set for the lock.

| Order | PR | Why here | Conflict or overlap |
|---|---|---|---|
| 1 | Infra 26 | Until it is settled, reviewing any other Infra PR also means deciding on a possible staging deploy | Base of 28 and 29. It is `behind`, and its author asks for the environment reviewers to be confirmed first |
| 2 | Data 38 | Small, addresses open issue Data 30, and needs no migration | Text overlap with 33 only |
| 3 | Sentinel 1, then 7 | Runtime `main` already uses code that exists only on these branches | 7 contains 1. 6 is documentation and independent |
| 4 | Core 39 | Three files, no overlap with 36, 40 or 41, and already the test pin in Data CI and Docs 118 | Its review feeds D2 |
| 5 | Core 41 | It gives AIO-143 a concrete contract, which D1 can point to | Customer and opportunity overlap with 36. Settle one shape and id prefix first |
| 6 | Core 40, then 43 | Independent in meaning from 41; larger, with its own RFCs still to ratify | Shares three files with 41, merges cleanly |
| 7 | Core 36 | Oldest base of the four, and 41 and 40 now cover part of it | Decide whether to narrow it to what they do not define |
| 8 | Core 42 | Model routing contract, separate from the CRM work | Needs small conflict fixes after 41, 40, 43 and 36. Runtime 86 and 89 are meant to map to it |
| 9 | Runtime 84 | Moves the Data pin the rest of the stack needs | Its runbook lists upgrade and rollback limits. Merging publishes a new image. Settle D2 first |
| 10 | Runtime 88 | Tenant boundary for AIO-142. Clean with `main` and with 84 | Conflicts with 86, 89 and 90 |
| 11 | Runtime 86, then 89 | 86 needs conflict work against `main` anyway, so doing it after 88 means doing it once | Off by default. 82 conflicts with both |
| 12 | Data 39, then Runtime 90 | Follow D1, and Core 41 so the shapes can be compared | 90's Data pin is behind 39. 90 conflicts with 88 and 89 |
| 13 | Infra 32 and 31 | Runtime 84's runbook needs 32 before cloud staging | 26 first. Both are `blocked` by branch rules. 31 says do not merge |
| 14 | Infra 28, then 29 | Follow 26. 28 needs a `validate.yml` fix and a refreshed reference table | 29's own workflow and script are already on `main` |
| 15 | Infra 27 | Offline checker, independent of 26 and 28 | `behind` only. Can be read at any time |
| 16 | Docs 125 | It states the optional-Twenty direction | Written before later merges, so its SHA table needs a refresh. It adds a top-level `audits/` folder, while audits live in `.aion/audits/` |
| 17 | Docs 126, then 127 | Self-contained offer documents | No overlap with the CRM PRs |
| 18 | Docs 111 | Its Gate B evidence is worth keeping under any direction | Resolve against `main`. Reword as connector evidence if D1 passes |
| 19 | Docs 99 | Historical deployment record, still useful | Shares four files with 107. Review it first and on its own |
| 20 | Docs 107 | Makes GE-001 depend on Twenty, which AIO-143 and AIO-144 reverse | Decide after D1. See the [manifest](twenty-retirement-manifest-2026-12-27.md) |
| 21 | Docs 118 | Its references have been overtaken | Refresh after D2, or keep it as a dated record |
| 22 | Docs 106 | The canonical-record idea fits AIO-143, but the text keeps Twenty as primary | Needs a new ADR number and a rewrite after D1 |

Not placed, with the reason:

- **On hold by their own text:** Data 33, Runtime 82, Infra 31.
- **Need rebasing or a scope check first:** Runtime 68, 74, 75; Infra 20; Data 1. Runtime 69 is optional connector work and depends on D1.
- **Independent proposals, any time:** Docs 91, 92, 93, 95, 109, 128; Sentinel 6. Docs 109 is the companion of Runtime 68.
- **Stale or overtaken:** Core 18; Docs 9, 39, 41, 42, 43, 44, 46, 57, 94. The manifest gives the reason for each.

## 6. Limits

- CI results are cited, not rerun. A pass on a PR head may predate the current `main`.
- No deployment, cloud, database or production state was checked.
- The test merges cover text only. Overlap in meaning comes from reading descriptions and file lists, not from a full code review.
- Descriptions are the authors' claims unless a link here shows the evidence.
