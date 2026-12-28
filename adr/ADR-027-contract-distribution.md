# ADR-027: Contract Distribution — Pinned Commits with an Alignment Check

- **Status:** Proposed (draft for decision; no pin, CI, package or release change is authorized)
- **Date:** 2026-12-27
- **Decision Owners:** CEO LOO (accountable)
- **Related:** [ADR-002](ADR-002-runtime-host-ownership.md),
  [ADR-008](ADR-008-authority-and-provenance-primitives.md),
  [ADR-021](ADR-021-sovereign-agent-platform-boundaries.md),
  [dependency rules](../repositories/dependency-rules.md#one-contract-surface-pin-lock),
  [data contracts](../engineering/data-contracts.md)
- **Linear:** AIO-119 (parent AIO-10)

## What Loo is asked to decide

| # | Question | Recommendation |
|---|---|---|
| 1 | How do repositories depend on `@aion/core`? | Keep commit pins, and add a check that they agree (option 1) |
| 2 | Where do canonical entities live? | Control-plane contracts stay in `@aion/core`. Stored business records stay in `aion-data`. No split |
| 3 | When does `schemaVersion` change? | One whole number per contract, raised only for a breaking change |
| 4 | What is a tenant id? | An opaque string in one shared format. `tnt_` is allowed for new ids and never required |

Each can be accepted or changed separately.

## Context

`@aion/core`, `@aion/data` and `@aion/sentinel` are not published anywhere. Each
consumer clones a fixed commit, builds it and links it with a `file:` dependency.
The dependency rules say every consumer must pin the same Core commit. Nothing checks
that, and it is not true today.

Everything in this section was read from source on 2026-12-27.

### Who pins what

| Consumer, at its `main` | Core | Data | Sentinel |
|---|---|---|---|
| [Data `218379d9`](https://github.com/Ceoloo/aion-data/blob/218379d918a2efade5755f15915da4fd04bc1fbd/scripts/setup-core.mjs) | `7eca6a20` | itself | none |
| [Runtime `2f6245a7`](https://github.com/Ceoloo/aion-runtime/blob/2f6245a79d66fc4832d453104f70d85cc567b2ec/scripts/setup-deps.mjs) | `7eca6a20` | `66f7f9cc` | `b2ff8d26` |
| [Products `568211d2`](https://github.com/Ceoloo/aion-products/blob/568211d2c0bd51129f964440ffa81603d2db1bfc/scripts/setup-core.sh) | `52ecf40b` | none | none |
| [Recorded lock](../releases/platform-contract-lock.json) | `52ecf40b` | `5da145ae` | none |

| Pinned commit | On its repository's `main`? |
|---|---|
| Core `7eca6a208224fda0de00e8549ba73d3542b2f2bb` | **No.** It is the head of Core PR 34, which was squash-merged as `6ba12ace604055b1f98d9f12a737059e609b8c44`. The two file trees are identical |
| Core `52ecf40b860ec9e32fe62c3fc8a8252c5ad17157` | Yes, 8 commits behind `696c16ab20c748f57c1d60e650f1d75f790695c8` |
| Data `66f7f9cc5c9ad544073a789342d6fe8b32947582` | Yes, 20 commits behind. It has 15 migrations; `main` has 24 |
| Data `5da145ae74ea5fa1a6e8deccc129d2f9574f4bc4` | Yes, 26 commits behind. It has 13 migrations |
| Sentinel `b2ff8d26e0a0c2ed3265bb72440f346fc15d80b7` | **No.** Sentinel `main` holds only its first commit. The code is in open Sentinel PR 1 |

The two off-`main` commits are held by side branches and by GitHub's own pull request
refs. Deleting the branches might not break a build, because Runtime and Data fetch the
commit by its SHA. That was not tested and should not be relied on.

### How the pins are used

- **Data** runs `scripts/setup-core.mjs`, also as `preinstall`. CI runs it, then `npm ci`.
- **Runtime** runs `scripts/setup-deps.mjs` in CI and in the image build. It copies its
  own Core build into Data's vendor folder, so the Core commit that Data was tested with
  is ignored without a warning if the two differ.
- **Products** runs `scripts/setup-core.sh` in four CI jobs, including the image build. It
  does not fetch the commit by SHA, so its pin must be on a branch.
- `AION_CORE_REF`, `AION_DATA_REF` and `AION_SENTINEL_REF` override the Runtime and Data
  defaults. CI uses them for test-only candidate jobs: Data tests Core `d609d965`; Runtime
  tests Data `2a759744` and Sentinel `36499a6c`.
- All the Core commits above say version `0.1.0`, so the version number identifies nothing.

### What breaks when a pin moves

Local trial in scratch clones on Node 22, with no database and nothing pushed:

| Consumer code | With Core | Result |
|---|---|---|
| Data `main` | `7eca6a20`, `6ba12ace`, `696c16ab` (`main`) | Typecheck passes; 14 of 14 contract tests pass |
| Data `main` | `52ecf40b` (the recorded lock) | **Fails:** 22 type errors; 1 of 14 contract tests fails |
| Runtime `main`, Data `66f7f9cc` | `7eca6a20`, `696c16ab` | Typecheck passes; 64 of 64 gateway tests pass |
| Runtime `main`, Data `218379d9` | `696c16ab` | Typecheck passes; 64 of 64 gateway tests pass |
| Runtime `main`, Data `66f7f9cc` | `52ecf40b` | **Fails:** Data does not build; Runtime has 31 type errors |
| Products `main` | `52ecf40b`, `7eca6a20`, `696c16ab` | Typecheck passes; 86 of 86 tests pass |

So moving forward is cheap today, and moving back to the recorded lock is not possible.
Database tests, image builds and acceptance runs were not part of this trial.

A Data pin carries more than types. It brings migrations, which run at deploy.
Moving the Data pin back does not undo a migration that has been applied.

### The lock file

[platform-contract-lock.json](../releases/platform-contract-lock.json) still says
"proposed", dates from 2026-09-26, has no Sentinel entry, and lists pins that Data and
Runtime no longer use. Only Products matches it.

### Private package, public repository

`aion-core` is a public repository. Its `package.json` says `"private": true` and
`"license": "UNLICENSED"`. In practice:

- `private` only makes npm refuse to publish the package. It does not hide the source [N1].
- `UNLICENSED` is npm's way to say no use is licensed [N1]. GitHub's terms still let other users view and
  fork a public repository on GitHub [G6].
- What outsiders may do beyond that is a legal question. This ADR does not answer it.

## Decision

**Proposed:** we will keep commit pins and make their agreement a checked rule.

### 1. Distribution

1. Consumers keep pinning full 40-character commits and building from source.
2. A pin must be on the source repository's `main`. After a squash merge, pin the commit
   on `main`, never the pull request's head.
3. `releases/platform-contract-lock.json` is the only list of approved sets. It holds a
   `current` set and, during a change, one `next` set.
4. Each consumer runs the check below on every pull request.
5. No registry, package rename or new repository for now.

#### The rule

A consumer passes only if all of these hold. Anything unreadable is a failure, not a skip.

| Id | Rule |
|---|---|
| P1 | Each pin appears exactly once in its setup script, as a literal 40-character SHA |
| P2 | Each pin is an ancestor of, or equal to, the source repository's `main` |
| P3 | All of the consumer's pins match the same lock set: all `current`, or all `next`. Mixing sets fails |
| P4 | In a set that has both, the Data commit itself pins that set's Core commit |
| P5 | A job that publishes an image or release sets no `AION_*_REF` override and uses `current` |
| P6 | `next` becomes `current` only when every consumer's `main` already matches `next` |

Test-only candidate jobs may still use overrides. The check reads the default in the
script, so those jobs do not affect it. Being behind `main` is a warning, not a failure.

#### Lock shape

```json
{
  "current": { "core": "<sha>", "data": "<sha>", "sentinel": "<sha>" },
  "next": { "core": "<sha>", "data": null, "sentinel": "<sha>" },
  "consumers": {
    "aion-data": ["core"],
    "aion-runtime": ["core", "data", "sentinel"],
    "aion-products": ["core"]
  }
}
```

`null` means "not chosen yet". A consumer that needs that entry cannot use the set.

#### Pseudocode

```text
SOURCE = { core: aion-core, data: aion-data, sentinel: AION-SENTINEL }

read_pins(repo, commit):
  for key in lock.consumers[repo]:
    found = literal SHAs for key in the setup script at commit
    require count(found) == 1 and found[0] is 40 hex characters      # P1
  return pins

on_main(key, sha):
  fetch full history of SOURCE[key] main                             # not shallow
  return sha is main, or an ancestor of main

check_set(set):
  for key, sha in set where sha is not null:
    require on_main(key, sha)                                        # P2
  if set.core and set.data:
    require read_pins(aion-data, set.data).core == set.core          # P4

matches(pins, set):
  return set exists and for every key in pins:
         set[key] is not null and set[key] == pins[key]

check_consumer(repo, commit, publishing):
  lock = lock file at aion-docs main
  check_set(lock.current); if lock.next: check_set(lock.next)
  pins = read_pins(repo, commit)
  for key, sha in pins: require on_main(key, sha)                    # P2
  require matches(pins, lock.current) or matches(pins, lock.next)    # P3
  if publishing:                                                     # P5
    require no AION_*_REF is set
    require matches(pins, lock.current)

check_promotion(old_lock, new_lock):          # on lock pull requests in aion-docs
  check_set(new_lock.current); if new_lock.next: check_set(new_lock.next)
  if new_lock.current != old_lock.current:                           # P6
    require new_lock.current == old_lock.next
    for repo in new_lock.consumers:
      require matches(read_pins(repo, main), new_lock.current)

any error, missing file or failed fetch -> FAIL
```

A scratch version of P1 to P4 was run against today's `main` branches. It reported five
failures: three off-`main` pins (Core in Data and Runtime, Sentinel in Runtime), and
Data and Runtime each matching no set. Made-up cases behaved as intended: an aligned set
passed, and a mixed set and a Data commit with the wrong Core were refused.

P5 has a cost: Runtime and Products publish an image on every push to `main`, so a merge on
`next` would not publish until promotion. That is intended.

### 2. Where canonical entities live

- **`@aion/core`** keeps control-plane contracts: ids, enums, envelopes, ports and policy
  shapes, including a connector contract.
- **`aion-data`** keeps stored business records, as the data contracts and
  [ADR-021](ADR-021-sovereign-agent-platform-boundaries.md) already say.
- Business entities get one definition each. Open Core PRs 36 and 41 both describe a
  customer and an opportunity. Settle on one before either merges.
- Core's contracts folder is almost free of the rest of Core: one file imports the clock.
  A later split stays cheap, so there is no need to do it early.

### 3. `schemaVersion`

On `main`, only `AgentHandoff` has one, fixed at `"1"`. Core PRs 36, 41 and 43 propose more.

1. It is a whole number written as a string, one per contract. It is not the package version.
2. **Raise it** when a field is removed, renamed or made required, or when a type, meaning,
   unit or id format changes, or validation gets stricter.
3. **Do not raise it** for a new optional field. Readers that are not strict drop unknown
   fields without an error, so a reader must be updated before it re-saves such a record.
   For a strict reader, a new field is a breaking change.
4. **A new enum value** needs no raise if every reader is on the new pin before anything
   writes it. If a reader is outside the lock, raise it.
5. To raise: add version 2 beside version 1, let readers accept both, then switch writers.
   Never rewrite stored rows in place. Remove version 1 only when no stored record or
   sender uses it.
6. Unknown versions are refused.
7. Core PR 36 uses one constant for all its entities, so changing one would raise them all.
   Give each contract its own.

### 4. Tenant id

What is accepted today:

| Place | Rule |
|---|---|
| Core contracts | Any non-empty string |
| Runtime API key settings and tenant header | Any non-empty string; the header must be in the caller's list |
| Sentinel `b2ff8d26` | 1 to 128 of `A-Z a-z 0-9 . _ : / -` |
| Data, older tables such as executions, approvals and grants | Any text; some allow null |
| Data, newer tables (migrations 0016 to 0019 and 0025) | `^[A-Za-z0-9][A-Za-z0-9._:-]{0,127}$` |
| Core PR 36 (open) | Must start with `tnt_` |

`tnt_` appears nowhere on `main` in Core, Data or Runtime. Tests and defaults use plain
names such as `tenant-a`. Sentinel accepts `/` and a leading symbol, but newer Data tables refuse
both, so an id could pass sign-in and then fail on write.

**Proposed:** adopt the newer Data pattern as the one format, defined once in Core. Treat
the id as opaque: nothing reads meaning from it. New tenants may be created as `tnt_<uuid>`,
which already fits. Core PR 36 should drop its prefix rule.

Requiring `tnt_` would:

- reject every existing id at the first parse;
- mean rewriting about 20 tenant columns, including composite keys and foreign keys;
- collide with history tables that block updates by design;
- have to happen together with sign-in bindings, API key settings and the row-level
  security setting, which compares ids exactly. A miss hides rows instead of raising an error.

Before tightening Core, someone with access must check that live ids fit the pattern.
This ADR did not look at any live data.

## Alternatives Considered

GitHub facts are from GitHub's documentation, listed under [Sources](#sources).

| | 1. Pins plus check (recommended) | 2. GitHub Packages, semver | 3. Separate contracts package or repository |
|---|---|---|---|
| **Set-up effort** | Small: one script, one CI step in three repositories, one lock check | Medium: rename, publish workflow, tokens in every build | Large: option 1 or 2, plus moving code and every import |
| **Per Core change that all need** | Core PR, 3 consumer PRs, 3 small lock edits | Core PR and release, 3 consumer PRs, a Data release | As option 1 or 2, plus a contracts PR first |
| **Agents need** | Nothing new; the repositories are public | A classic access token in each workspace | Same as the option it is built on |
| **Main failure** | Lock and pins disagree: CI says so | Missing token, or a wrong version number on a breaking change | Contracts and Core drift apart |
| **Money** | None | Free if public. Private: included quota, then charges | Same as the option it is built on |
| **Rollback** | Revert the pin and lock edits | Pin the older version | Hard once imports have moved |
| **Rolls back migrations?** | No | No | No |

### Option 2: GitHub Packages with semver releases

What is better: readable versions, faster installs, and a peer dependency could make npm
itself refuse a Data and Core mismatch.

Why not now:

- **The name does not fit.** The scope must be the GitHub account name [G3]. These repositories belong to
  the user account `Ceoloo`, so `@aion/core` cannot be published there. It would become
  `@ceoloo/...`. An npm alias could keep imports as they are.
- **Even public packages need a token to install** [G3]. Outside Actions that is a classic
  personal access token [G2]. Every laptop, agent workspace, image build and hosted build needs
  one. Today none does.
- **Each consuming repository needs access** to a private package [G4]. GitHub warns that giving a
  public repository access may also give it to that repository's forks [G4].
- **Visibility is one-way.** Packages start private, and a public one cannot be made private
  again [G4]. A private package would add little secrecy, because the source is already public.
- **Deletion has limits.** A public version with more than 5,000 downloads needs GitHub
  Support, and restoring works for 30 days [G5].

Cost: public packages are free. A private one on GitHub Free includes 500 MB of storage,
shared with Actions artifacts, and 1 GB of transfer a month. Pro includes 2 GB and 10 GB.
Installs in Actions with the built-in token do not count [G1]. Beyond that the calculator shows
$0.25 per GB stored and $0.50 per GB transferred [G7]. The Core package is about 0.2 MB packed,
so cost is not the deciding factor. The account's plan and current usage were not checked.

Migration: choose the name and visibility, remove `private`, add a publish workflow,
publish from `main`, add tokens, then move Data, Runtime and Products in that order. Keep
the setup scripts until all three have shipped once.

### Option 3: separate `@aion/contracts` package or repository

What is better: consumers would not rebuild for orchestration changes, and the contract
surface would be small and clear.

Why not now: it does not answer how packages are delivered, so option 1 or 2 is still
needed. It adds another pin and another place to change first. Runtime and Data use Core's
ports and policy as well as its types, so they would pin both. A new repository also needs an
owner under [ADR-021](ADR-021-sovereign-agent-platform-boundaries.md).

Migration: move the contracts folder, have Core re-export it so imports keep working, add
the new pin, then move imports one repository at a time.

### What `private` and `UNLICENSED` mean for each option

| Option | Effect |
|---|---|
| 1 | No change to either field |
| 2, private package | `private` must be removed to publish. The source stays public, so only the built package is restricted |
| 2, public package | The same, and anyone with a GitHub token could install it. The licence field would still say no use is licensed, so decide that wording first |
| 3 | The same choices again for the new package, plus whether its repository is public |

## Consequences

### Positive

- Disagreement shows up on a pull request instead of in a deploy.
- No new account, token, bill or package name.
- Every pin is on `main`, so it can be reviewed and does not depend on a side branch.
- Agents get one rule: change the lock first, then match it.

### Negative

- A change that everyone needs still takes several pull requests.
- Clean builds stay slow, because each consumer clones and builds Core.
- Commit SHAs say nothing about compatibility. The consumer's tests have to.
- The check depends on GitHub being reachable. If it is not, CI fails.
- `aion-docs` has no CI today. The lock check would be its first workflow.

### What would change this recommendation

Move to option 2 if any of these becomes true:

- someone outside AION, or a closed-source app, must install the contracts;
- a source repository becomes private, so every clone needs a credential anyway;
- a fourth or fifth repository starts to consume Core;
- building Core from source becomes a real delay in CI.

Add option 3 if a consumer needs the contracts without the rest of Core, such as a browser
app, or if contracts and orchestration need different owners or licences.

## Implementation Notes

Nothing here is authorized by this draft. If accepted, each step is its own reviewed change:

1. **Choose the first set.** Core `6ba12ace` is the smallest step for Data and Runtime,
   because its files are identical to what they use now. Products moves forward to it.
2. **Settle Sentinel.** Its pin can only pass P2 once Sentinel PR 1 is on `main`. A squash
   merge would leave `b2ff8d26` off `main`, so either use a merge commit or pin the new commit.
3. **Open `next`** in the lock with Core and Sentinel, and Data as `null`.
4. **Move Data's Core pin** and merge. Record that Data commit in `next`.
5. **Move Runtime and Products.** For Runtime this brings at least nine more migrations, so
   combine it with the review of Runtime PR 84, including its backup and rollback notes.
6. **Promote** `next` to `current`.
7. **Turn the check on.** Run it as report-only during steps 3 to 6, then make it required.

**Rollback:** before promotion, revert the consumer's pin and remove `next`. After
promotion, open a new `next` that names the older commits. Check database compatibility
first, because migrations stay applied. The check itself can be switched off without
touching any build.

**How to depend on the contracts, if accepted:** import from `@aion/core`, never copy a
shape, pin the commit in the lock, and change the lock first.

## Follow-up Decisions

- The first aligned set, and who may approve a promotion.
- How Sentinel PR 1 should merge.
- Which of Core PRs 36 and 41 defines customer and opportunity.
- Whether `UNLICENSED` on a public repository is what Loo wants. This may need legal advice.
- Whether live tenant ids already fit the shared format.

## Sources

Checked on 2026-12-27. The fetch service returned stored copies, so each date is when
that copy was taken. Re-read the pages before spending money or publishing.

| Ref | Page | Copy taken |
|---|---|---|
| G1 | [GitHub Packages billing](https://docs.github.com/en/billing/concepts/product-billing/github-packages) | 2026-11-10 |
| G2 | [Permissions for GitHub Packages](https://docs.github.com/en/packages/learn-github-packages/about-permissions-for-github-packages) | 2026-10-30 |
| G3 | [Working with the npm registry](https://docs.github.com/en/packages/working-with-a-github-packages-registry/working-with-the-npm-registry) | 2026-11-05 |
| G4 | [Access control and visibility](https://docs.github.com/en/packages/learn-github-packages/configuring-a-packages-access-control-and-visibility) | 2026-10-30 |
| G5 | [Deleting and restoring a package](https://docs.github.com/en/packages/learn-github-packages/deleting-and-restoring-a-package) | 2026-11-05 |
| G6 | [GitHub Terms of Service, section D](https://docs.github.com/en/site-policy/github-terms/github-terms-of-service) | 2026-12-23 |
| G7 | [GitHub pricing calculator](https://github.com/pricing/calculator?feature=packages) | 2026-12-10 |
| N1 | [npm package.json reference](https://docs.npmjs.com/cli/v10/configuring-npm/package-json) | 2026-12-27 |
