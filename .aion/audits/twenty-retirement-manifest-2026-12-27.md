# Twenty and superseded-work retirement manifest (2026-12-27)

- **Issue:** AIO-141
- **Companion:** [GitHub baseline map](github-baseline-map-2026-12-27.md), which holds the exact SHAs
- **Status:** proposal. Nothing listed here has been edited, archived, closed or deleted.

**The rule applied (AIO-143, AIO-109):** AION owns its customer, lead, opportunity and activity records. Twenty is one optional connector.

- **Twenty as an optional adapter: keep.**
- **Twenty as the core CRM, or as a condition for a release: retire.**

**Until an owner decides:** ADR-019 is still Accepted, so it still governs on paper. This changes no provider setting. GE-001 stays UNVERIFIED. Nothing here allows a cutover.

**Actions used**

| Action | Meaning |
|---|---|
| Keep | Leave as it is |
| Mark superseded | Add a dated note and a link to the replacement. Do not remove or rewrite the text |
| Reword | Change the current guidance; Git history keeps the old wording |
| Close | Close the PR or issue with a link to its replacement. Keep the branch |
| Archive | Move out of the active index. Keep it in the repository |

"Owner" means Loo. ADR-019 names the CEO as the accountable decider, and an [ADR is changed only by a new ADR](../../adr/README.md).

## 1. Decide this first

| ID | Item | Why it is superseded | Evidence to keep | Proposed action | Who decides |
|---|---|---|---|---|---|
| T-01 | [ADR-019](../../adr/ADR-019-crm-soe-ownership-path.md), decision 1: Twenty is the primary CRM | AIO-143 makes it optional | The whole ADR, its date and its alternatives | **Mark superseded in part**, by a new ADR. Update its row in the [ADR index](../../adr/README.md) too | Owner |

Most later rows wait for T-01. These parts of ADR-019 still fit the new direction and should be carried into the new ADR: all CRM writes go through Runtime, providers can be swapped, agents never reach a CRM directly, and no new CRM microservice.

The new ADR also has to settle where AION's own customer records live. ADR-019 blocks CRM entity tables in `aion-data` until a follow-up ADR. Docs 106 drafts one, and [Core 41](https://github.com/Ceoloo/aion-core/pull/41) proposes the connector contract. [Data 39](https://github.com/Ceoloo/aion-data/pull/39) already adds such tables in a draft, so this decision is needed before that PR can be settled.

## 2. Keep: Twenty as an optional adapter

| ID | Item | Why it stays | Note | Who decides |
|---|---|---|---|---|
| K-01 | Runtime [`src/adapters/crm/`](https://github.com/Ceoloo/aion-runtime/tree/2f6245a79d66fc4832d453104f70d85cc567b2ec/src/adapters/crm) (provider choice, live Twenty backend, tests) | It is the adapter. It is selected only by `CRM_PROVIDER=twenty`; unset means the existing provider | Later work: map it to the Core 41 contract if that is accepted | Runtime maintainer |
| K-02 | Fake Twenty stand-in in Runtime [`src/adapters/ghl/fake-ghl-backend.ts`](https://github.com/Ceoloo/aion-runtime/blob/2f6245a79d66fc4832d453104f70d85cc567b2ec/src/adapters/ghl/fake-ghl-backend.ts), and the seed guard in `src/gateway.ts` | Tests need it | None | Runtime maintainer |
| K-03 | The [synthetic-write guard](https://github.com/Ceoloo/aion-runtime/blob/2f6245a79d66fc4832d453104f70d85cc567b2ec/src/adapters/ghl/production-write-eligibility.ts) that covers live Twenty | It is a safety control | Must not be lost in any cleanup | Runtime maintainer and security |
| K-04 | [`proof:rcaos-at-twenty`](https://github.com/Ceoloo/aion-runtime/blob/2f6245a79d66fc4832d453104f70d85cc567b2ec/scripts/rcaos-at-twenty-proof.sh) and its CI step | It tests the adapter | It runs in Runtime's main CI job, so a Twenty-only failure would also fail Runtime CI. Decide whether an optional connector should do that. Do not drop the test | Owner |
| K-05 | Infra [Twenty overlay](https://github.com/Ceoloo/aion-infra/tree/91aa7aa5d83fb9bd2cdb0669693f25b3192b547c/providers/vps/twenty), `.env.example` entries and [credentials design](https://github.com/Ceoloo/aion-infra/blob/91aa7aa5d83fb9bd2cdb0669693f25b3192b547c/docs/design/external-credentials.md) | Off by default behind the `twenty` profile | Defaults to image `v0.40.0`. Review the version before any use. The design doc says "primary SoE"; see R-09 | Infra maintainer |
| K-06 | AIO-109, optional Twenty connector | Already re-scoped as optional | Its older comments describe a required cutover. Keep them as history | Owner |
| K-07 | [Runtime 69](https://github.com/Ceoloo/aion-runtime/pull/69), protected-record list and a fail-closed live test harness | Connector-specific, and its live test is not in default CI | Review only if the connector is selected. It also fixes a stale statement (R-08) | Runtime maintainer |

## 3. Retire: Twenty as the core or a release requirement

"After T-01" means the change should wait for the new ADR.

| ID | Item | Why it is superseded | Evidence to keep | Proposed action | Who decides |
|---|---|---|---|---|---|
| R-01 | [CRM-001 mission](../missions/CRM-001-twenty-integration-benchmark.md) and its row in the [mission index](../missions/README.md) | Its outcome is Twenty as the primary CRM | Merged work, gate definitions, constraints | After T-01, **mark superseded**. Continue connector work under AIO-109 | Owner |
| R-02 | [CRM-001 cutover sequence](../../roadmap/crm-001-cutover-sequence.md) | It is an active plan to switch production to Twenty | Gates A to D, the isolation checks and the v0.40 findings. They are good connector acceptance tests | After T-01, **mark superseded** as a platform roadmap. Reuse the gates for the connector | Owner |
| R-03 | [GE-001 live pack template](../evidence/GE-001/live-acceptance-pack-template.md) | It requires CRM-001 Gates A to D and a Twenty record. AIO-144 asks for certification without Twenty | The template as filed | After T-01, **reword** the prerequisites to be provider-neutral | Owner |
| R-04 | [Growth blockers readiness, 2026-11-10](../../roadmap/growth-blockers-readiness-2026-11-10.md) | It lists the Twenty cutover as a blocker | The dated scoreboard | **Mark superseded** in the header. Do not edit the scores | Owner |
| R-05 | [Revenue ledger v1](../../architecture/revenue-ledger-v1.md), CRM row and `crm_provider` field | It names Twenty as system of record for contacts and opportunities | None beyond Git history | After T-01, **reword** to AION records plus a provider reference | Owner, with the Data maintainer |
| R-06 | [Restricted external gateway](../../architecture/restricted-external-gateway.md), Twenty rows | One row calls it the primary CRM | The egress rules. They still apply to an optional Twenty | After T-01, **reword** the role only. Keep the rules | Owner and security |
| R-07 | [Client onboarding playbook](../../offers/client-onboarding-playbook.md), [scope template](../../offers/implementation-scope-template.md) and [portfolio registry](../../governance/portfolio-registry.md) | They present Twenty as the approved path or a dependency | None beyond Git history | After T-01, **reword** to "approved CRM connector, if any" | Owner |
| R-08 | Runtime [`docs/crm-provider-selection.md`](https://github.com/Ceoloo/aion-runtime/blob/2f6245a79d66fc4832d453104f70d85cc567b2ec/docs/crm-provider-selection.md) | It plans a cutover. It also says live Twenty is a stub, while `live-twenty-backend.ts` exists | The rules that keep the default provider unchanged | **Reword** as connector setup. Runtime 69 has part of the fix | Runtime maintainer |
| R-09 | Infra credentials design, "primary SoE" wording (K-05) | Same reason as T-01 | The secret-handling rules | After T-01, **reword** one phrase | Infra maintainer |
| R-10 | [ADR-024](../../adr/ADR-024-platform-capability-interoperability.md), CRM row, and [ADR-021](../../adr/ADR-021-sovereign-agent-platform-boundaries.md), item 7 | Both point to ADR-019 and the CRM-001 gates | Both ADRs in full. Their limits on cutover and live writes stay valid | **Keep** the text. The new ADR says how to read these references | Owner |

### Keep unchanged as historical evidence

| ID | Item | Why |
|---|---|---|
| H-01 | [CRM-001 reuse audit, 2026-10-20](crm-001-infrastructure-reuse-2026-10-20.md) | Dated audit. It explains why no new CRM service was built |
| H-02 | [Sovereignty inventory, 2026-10-19](sovereignty-inventory-2026-10-19.md) | Dated audit. A later audit replaces it; nobody edits it |
| H-03 | [CRM-001 gate evidence packet](../evidence/CRM-001/gate-evidence-packet.md) | Records Gate B as passed and A, C and D as missing. Reuse it if the connector is selected |
| H-04 | Runtime [synthetic CRM write incident record](https://github.com/Ceoloo/aion-runtime/blob/2f6245a79d66fc4832d453104f70d85cc567b2ec/docs/incidents/2026-09-27-ol001-synthetic-crm-write.md) | Incident evidence. Its exclusion of affected records must hold for any future connector or import |
| H-05 | Merged PRs: Runtime [64](https://github.com/Ceoloo/aion-runtime/pull/64) and [67](https://github.com/Ceoloo/aion-runtime/pull/67), Infra [21](https://github.com/Ceoloo/aion-infra/pull/21), Docs [102](https://github.com/Ceoloo/aion-docs/pull/102) and [103](https://github.com/Ceoloo/aion-docs/pull/103) | Provenance of the adapter, overlay and gates |

## 4. Open pull requests about Twenty

| ID | PR | Why it is affected | Evidence to keep | Proposed action | Who decides |
|---|---|---|---|---|---|
| P-01 | [Docs 107](https://github.com/Ceoloo/aion-docs/pull/107), GE-001 on Twenty | It makes Twenty a release requirement. AIO-143 and AIO-144 reverse that. It also conflicts with `main` | The OL-001 record exclusion and the note that the CRM cleanup is **unverified**. Both must move to the provider-neutral GE-001 plan first | **Close** as superseded, after moving those two points | Owner |
| P-02 | [Docs 106](https://github.com/Ceoloo/aion-docs/pull/106), canonical CRM domain | AION-owned records match AIO-143, but the text keeps Twenty as primary, and ADR-020 is already taken | Review revisions: field authority, durable sync, tenant isolation, consent and erasure | **Keep** the design. Rewrite under a new number, possibly as the ADR that T-01 needs | Owner |
| P-03 | [Docs 111](https://github.com/Ceoloo/aion-docs/pull/111), Gate B evidence | The evidence is valid; the Gate D cutover framing is not | Gate B run and merge links | **Keep** the evidence as connector evidence. Resolve the conflict with `main` | Owner |
| P-04 | [Docs 125](https://github.com/Ceoloo/aion-docs/pull/125), commercialization audit | It states the new direction. It is not superseded | All | **Keep**. Refresh its SHA table. It is an audit, so it does not replace the ADR in T-01 | Owner |

## 5. Issues that still assume Twenty or an old target

| ID | Issue | Why | Evidence to keep | Proposed action | Who decides |
|---|---|---|---|---|---|
| I-01 | AIO-37, certify GE-001 | Its "locked order" requires the Twenty cutover, pending Docs 107. AIO-144 asks to remove that | Acceptance list and exclusions | **Reword** once P-01 is decided | Owner |
| I-02 | AIO-35, deploy Runtime 57 and record production identity | It targets `20fe3a43`, while Runtime `main` has moved on. [Docs 99](https://github.com/Ceoloo/aion-docs/pull/99) says that deployment ran | Digest, run link and rollback notes in Docs 99 | **Reword** or **close** after checking Docs 99 | Owner and maintainer |
| I-03 | AIO-36, CRM record cleanup | Canceled. That does not prove the cleanup happened | The incident record (H-04) and the open evidence exception | **Keep** closed, and keep the exception visible in the GE-001 plan | Owner |
| I-04 | AIO-55, one approved internal CRM task write | Already excludes a Twenty cutover | All | **Keep** | Owner |
| I-05 | AIO-143, AIO-144, AIO-146 | They carry the new direction | All | **Keep** | Owner |

None of the open GitHub issues in the six repositories read concerns Twenty.

## 6. Other superseded or stale items

These are not about Twenty. "Close" is a suggestion; check for unique content first.

| ID | Item | Why | Evidence to keep | Proposed action | Who decides |
|---|---|---|---|---|---|
| S-01 | [Contract lock](../../releases/platform-contract-lock.json) | Recorded 2026-09-26 as "proposed". Runtime and Data no longer match it | The old values, in Git history | **Replace** in one reviewed change with all pins | Owner and maintainers |
| S-02 | [Docs 118](https://github.com/Ceoloo/aion-docs/pull/118), Phase 1 review lock | It names a Runtime head that changed before merge | The dated CI evidence | **Keep** as a dated record, or refresh. Do not use as the current lock | Owner |
| S-03 | [Docs 57](https://github.com/Ceoloo/aion-docs/pull/57), four composability ADRs | ADR-005 to ADR-008 now mean other decisions, and it conflicts in 4 files | Decisions not recorded on `main` under these titles, such as package direction | **Close**, after deciding whether any decision needs a new number | Owner |
| S-04 | [Docs 9](https://github.com/Ceoloo/aion-docs/pull/9) and [41](https://github.com/Ceoloo/aion-docs/pull/41) | They change no files | Discussion only | **Close** | Owner |
| S-05 | [Docs 39](https://github.com/Ceoloo/aion-docs/pull/39), [42](https://github.com/Ceoloo/aion-docs/pull/42), [43](https://github.com/Ceoloo/aion-docs/pull/43), [44](https://github.com/Ceoloo/aion-docs/pull/44) | September status notes on a branch that never reached `main` | Live-run evidence in 39 and 44; the blocker list in 43, which is not on `main` | **Archive** any unique evidence, then **close** | Owner |
| S-06 | [Docs 46](https://github.com/Ceoloo/aion-docs/pull/46), go-live checklist | `main` has its own [version](../../roadmap/production-golive.md), itself superseded by the [GE-001 checklist](../../roadmap/governed-execution-certify.md) | Any check not carried over | **Close** after comparing | Owner |
| S-07 | [Docs 94](https://github.com/Ceoloo/aion-docs/pull/94), ecosystem charter | `main` already has a different version of [that file](../../strategy/aion-universe-ecosystem-charter.md) | Differences between the two | **Close** after comparing | Owner |
| S-08 | [Core 18](https://github.com/Ceoloo/aion-core/pull/18), location read capability | One file on a September branch that never reached `main` | The catalog entry, if still wanted | **Close** or redo on `main` | Core maintainer |
| S-09 | [Data 1](https://github.com/Ceoloo/aion-data/pull/1), revenue sessions | `main` already has a repository file of the same name, and the PR conflicts in 4 files | Its recovery and stale-write tests, if not covered | **Close** after comparing. Runtime 88 still needs tenant ownership for these sessions | Data maintainer |
| S-10 | [Infra 29](https://github.com/Ceoloo/aion-infra/pull/29), solo staging qualification | Its workflow, script and tests are on `main` through [Infra 30](https://github.com/Ceoloo/aion-infra/pull/30) | Two small differences, plus Infra 28's content | **Close** or reduce to the differences | Infra maintainer |

**Branches to keep for now**, because default pins depend on them: Core `cursor/aio-47-continuous-assurance-a6f8` and Sentinel `feat/sentinel-foundation-v0`. See the map's [pin section](github-baseline-map-2026-12-27.md#4-cross-repository-pins).

## 7. Suggested order

1. Owner decides T-01 and the ADR number for it.
2. Move the two points named in P-01, then decide P-01 to P-03 and I-01.
3. Reword R-03 and R-05 to R-09 in one small PR per repository. Mark R-01, R-02 and R-04.
4. Compare and close section 6 items one at a time.

## 8. How this was checked

- Searched for "twenty" on `main` of Core, Data, Runtime, Infra, Sentinel and Docs. Core, Data and Sentinel have no match.
- Searched the local clones of the 11 other public repositories listed in the map for Twenty and CRM-001. No match. Their PRs and issues were not checked.
- Docs matches in vendored agent skills were left out.
- Linear issues were read on the same day. No Linear issue was changed. The issue search was by topic, so another issue could still mention Twenty.
- Private repositories are covered in a separate private map.
