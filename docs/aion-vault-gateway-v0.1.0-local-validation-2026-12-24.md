# AION Vault Gateway v0.1.0 — local validation record

**Date:** 2026-12-24 (ET)  
**Environment:** AION-NODE-001, local Linux workstation  
**Status:** Local MVP verified; production integration and hardening outstanding  
**Tracking:** [Action Engine #9](https://github.com/Ceoloo/aion-action-engine/issues/9)

This is a development/evidence record, not an architecture decision, canonical authorization contract, release certification, or production deployment report. It summarizes operator-reported terminal evidence and the delivered local gateway test results. Raw terminal transcripts, private filesystem paths, proposal identifiers, payloads and their associated digests are intentionally omitted from this public record.

## 1. Purpose and design

Connect the Obsidian knowledge layer to Hermes while separating reading, proposing, and publishing. Preserve the human knowledge scope and allow the operator to review individual machine-generated Markdown drafts before publication to the dedicated machine inbox.

The initial direct-write MCP experiment produced an unexpected file during a negative approval test. The specific failure mechanism was not established. Accordingly, direct-write MCP access was disabled rather than relying on the native approval mode as the write boundary.

The local gateway package introduces a separate proposal-only MCP adapter and an operator CLI.

- **Read:** filesystem MCP, configured globally read-only, with confined human and machine roots.
- **Propose:** `propose_note` queues a bounded Markdown draft in a local SQLite store; no note is published by this tool.
- **Review:** the operator sees the exact proposed content, target and canonical payload SHA-256 digest.
- **Decide:** an explicit proposal-specific TTY confirmation is required by the operator CLI. Invalid confirmation cancels the decision; rejection records a terminal outcome without publication.
- **Publish:** approval claims a pending proposal once and creates a new Markdown file in the dedicated inbox. Existing targets, unsafe names, traversal and symlinks are refused. Replays are blocked.
- **Record:** application ledger records proposal, rejection, approval/claim and commit events and resulting file hash. Interruptions are handled by explicit reconciliation, not automatic replay.
- **Operate:** the `av` shell wrapper supports status, pending, show, approve, reject and audit; without an ID, decision/review commands select a proposal only when exactly one is pending. It does not waive confirmation.

The gateway runs outside the canonical AION authorization plane. AION Core/Runtime remains the authority for governed production execution; Action Engine remains a satellite.

## 2. Completed validation

| Evidence | Outcome |
| --- | --- |
| Obsidian installation and Hermes filesystem MCP connectivity | Passed locally |
| Confined roots enumerated; permitted reads and out-of-scope read denial | Passed in reported local checks |
| Native direct-write positive approval experiment | File produced after manual approval |
| Native direct-write negative experiment | **Failed:** unexpected file present; cause unresolved; writer disabled |
| Gateway automated suite, off-node package validation | 15 passed, including terminal and MCP stdio tests |
| Gateway automated suite, AION-NODE-001 | 13 passed; 0 failed; 2 optional-dependency skips (terminal helper and MCP SDK) |
| Gateway initialized against dedicated inbox | Passed locally |
| Incorrect confirmation and explicit rejection | Cancelled or rejected as intended; rejected target absent |
| Proposal-only MCP connectivity | Passed; one discovered tool, `propose_note` |
| Hermes proposal submitted and independently inspected | Pending; target absent before approval |
| Exact operator approval | Committed; propose, approve/claim and commit ledger events observed |
| Independent file checksum comparison | Matched recorded committed file SHA-256 |
| Repeat approval on committed proposal | Refused; replay blocked |
| Second, actual development-log proposal | Reviewed and committed using `av approve` |

The recorded examples include two committed proposals and one rejected proposal; no failed executions were reported in these examples. This is not a comprehensive inventory of all node activity. A single observed approval-to-commit interval was approximately 36 ms, which is not a performance benchmark.

## 3. Current local operating posture

Normal Hermes CLI toolsets are limited to the read-only filesystem MCP and the proposal-only gateway MCP. Keep the native writer disabled; do not expose generic terminal, file or code execution capabilities to the normal vault session. Restart the session after tool configuration changes and verify the actual discovered tool inventory.

Operator commands:

```sh
av status
av pending
av show
av approve
av reject
av audit PROPOSAL_ID
```

Replace the placeholder with the actual proposal ID. If multiple proposals are pending, specify the intended ID for show/approve/reject. Review the proposal and enter the exact confirmation phrase when prompted.

## 4. Limits and outstanding controls

- This is a local, application-level workflow, not a hardened OS security boundary. Hermes and the local operator may share a Unix identity; a TTY confirmation is not cryptographic operator authentication.
- The ledger is not tamper-proof or independently attested. File publication and SQLite state are not a single transaction; interrupted execution may require manual reconciliation.
- The direct-write negative test remains a recorded failure, not a resolved native approval bug.
- Stronger process identity isolation, filesystem permissions, canonical authorization and event ingestion, externally protected evidence and operational recovery remain future work.
- The package is installed locally; source integration into Action Engine, deployment, Sentinel integration, and distributed exactly-once semantics are not established.
- This work does not change GE-001, revenue-workflow production verification, serving Runtime state, or production release gates.

## 5. Next increment — read-only execution evidence

Track implementation and acceptance criteria in Action Engine #9. Proposed MCP interface:

| Tool | Purpose |
| --- | --- |
| `get_proposal_status` | Retrieve bounded state metadata for a proposal. |
| `list_recent_proposals` | Return a bounded, paginated recent-proposal summary. |
| `get_execution_evidence` | Return bounded ledger events, decision/outcome, relevant timestamps and digests, with committed file-hash verification where supported. |

Expose metadata only; no raw note body, absolute local paths, approval, rejection, publishing, arbitrary query or filesystem mutation. Use safe input validation, bounded response sizes, scoped queries, appropriate handling of unknown IDs and interrupted executions, and distinguish recorded digests from independently observed file hashes. Verify the adapter's tool inventory and test the absence of mutation side effects, including for malformed input. Do not claim tamper-proof audit or production authorization based on the new read interface alone.

**Implementation status:** proposed; not implemented by this documentation change.
