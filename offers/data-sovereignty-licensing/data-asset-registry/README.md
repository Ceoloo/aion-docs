# Data Asset Registry — Prototype

- **Status:** Prototype for review (v0.1). Not used with a client yet, not production
- **Linear:** [AIO-97](https://linear.app/aion-empire/issue/AIO-97)
- **Date:** 2026-12-27
- **Spec:** [execution spec](../../aion-data-sovereignty-licensing-execution-spec.md) §5–§7
- **Files:** [schema.sql](schema.sql) · [test.sql](test.sql) · [test.sh](test.sh)

A small PostgreSQL 16 register of what data a client holds, who reviewed the
rights, and who approved any release. It stores **facts about data, never the
data**.

## Where it runs

- In a database the client controls and hosts. The client's administrator
  installs it and owns the backups.
- Do not copy it into a hosted CRM, an AION cloud, a public AI tool or a shared
  spreadsheet without a written sovereignty review. That includes exports and
  screenshots. If a CRM needs something, send only the minimum status the
  review allows.
- [aion-data](../../../architecture/data-layer.md) owns AION's canonical
  schemas. This prototype is not one of them. Making it one is a separate
  decision and pull request.

## Tables

| Table | Holds |
|---|---|
| `clients` | A short code per client, not a name |
| `client_members` | Which login may see which client |
| `data_assets` | Class, system, volume estimate, owner, sensitivity, status |
| `rights_reviews` | Findings, decision, who decided and when |
| `license_opportunities` | Possible buyer, terms summary, status |
| `release_approvals` (stub) | One person's approval of one release |
| `transfer_receipts` (stub) | What was sent by hand, to whom, and a file-list hash |

The stubs record manual steps. They send nothing. The full rights registry and
release workflow are AIO-100.

**Do not enter** client records, samples, file contents, personal data,
passwords, or contract text. Give a document reference instead. Length limits
discourage pasting, but only people can keep content out of free text.

| `sensitivity` | Use for |
|---|---|
| `public` | Already published by the client |
| `internal` | Ordinary internal material |
| `confidential` | Commercially sensitive, or covered by a confidentiality term |
| `restricted` | Regulated or personal records. The schema refuses to release these |

## Who can do what

| Role | Can | Cannot |
|---|---|---|
| `registry_reader` | Read its own client's rows | Write anything |
| `registry_editor` | Add and edit assets and opportunities; open a review | Decide a review or approve a release |
| `registry_reviewer` | Open and decide rights reviews | Approve a release |
| `registry_releaser` | Approve a release; log a receipt | Decide a review |
| Client's database administrator | Install, add logins and members | Should not be used for daily work: administrators bypass these rules |

- `registry_owner` owns the tables. Nobody logs in as it.
- **Deciders should be named client people.** AION staff should get `reader` or
  `editor` at most. The client chooses who holds each role; who must sign, and
  whether one person may hold two roles, is open (AIO-91, AIO-100).
- Give every person their own login. If an app shares one login between
  people, the database cannot tell them apart and these controls do not hold.

Add a person, as administrator:

```sql
CREATE ROLE example_person LOGIN IN ROLE registry_editor;  -- set sign-in per client policy
INSERT INTO data_registry.clients (id) VALUES ('client-a');
INSERT INTO data_registry.client_members VALUES ('example_person', 'client-a');
```

Remove access by deleting the `client_members` row and the login.

## What the database enforces

- **One client cannot see another.** Row-level security is on, and forced, for
  every table with client facts. It uses the login itself, not a setting the
  user could change.
- **No decision without a decider.** A decided review needs a name and time, the
  name must be the person logged in, and the database sets the time.
- **Decisions are final.** To change one, open a new review. The newest review
  counts, even while it is pending, so opening one pauses releases.
- **No release without a current approved review** of that same asset. If the
  asset's class, system, owner, volume or sensitivity changed afterwards, a new
  review is needed.
- **A receipt must match its approval,** and the rights are checked again.
- **No deleting** through any of the four roles.

If a transfer happened but the receipt is refused, treat it as an incident and
tell the client. Do not change the data to make the receipt fit.

## What it does not do

- It does not check that a review is correct, or that a contract is signed.
  Those are gates G1–G8 in the audit kit.
- It does not log reads. Turn on PostgreSQL logging if the client needs that.
- It does not encrypt. Use disk and backup encryption, and TLS for connections.
- It cannot stop the administrator. Limit and log that account.
- Two people working at once is handled at PostgreSQL's default isolation level
  (`READ COMMITTED`). Do not raise it without testing again.

## Install and test

```bash
psql -v ON_ERROR_STOP=1 -d <database> -f schema.sql   # once, as administrator
./test.sh                                              # throwaway cluster, non-root user
```

`test.sh` makes a temporary PostgreSQL 16 cluster on a local socket, runs the
checks on invented data, and removes it. Set `PG_BIN` or `PG_PORT` if yours
differ. Installing twice fails and changes nothing, because the whole file is
one transaction.

To remove the prototype: back up first, then `DROP SCHEMA data_registry CASCADE`
and drop the five roles. This permanently deletes the register, so the client
must approve it.
