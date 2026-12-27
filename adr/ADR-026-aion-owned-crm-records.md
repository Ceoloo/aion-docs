# ADR-026: AION Owns Its CRM Records; External CRMs Are Optional Connectors

- **Status:** Accepted (ownership only; no cutover, activation or release authorization)
- **Date:** 2026-12-27
- **Accepted:** 2026-12-27
- **Decision Owners:** CEO LOO (accountable)
- **Supersedes in part:** [ADR-019](ADR-019-crm-soe-ownership-path.md), decisions 1, 4 and 6
- **Related:** [ADR-003](ADR-003-execution-gateway-into-runtime.md),
  [ADR-015](ADR-015-workspace-product-module-contract.md),
  [ADR-016](ADR-016-sovereign-intelligence-doctrine.md),
  [ADR-018](ADR-018-restricted-external-gateway.md),
  [ADR-021](ADR-021-sovereign-agent-platform-boundaries.md),
  [ADR-024](ADR-024-platform-capability-interoperability.md)
- **Linear:** AIO-143, AIO-109, AIO-141

## Context

ADR-019 chose Twenty as the primary CRM and blocked CRM tables in `aion-data` until
a follow-up ADR. Two things changed since:

- AIO-143 made AION the owner of customer, lead, opportunity and activity records,
  with Twenty as one optional adapter.
- CRM, Calendars and Conversations were approved as built-in apps on 2026-12-27. Under
  the [built-in apps amendment](ADR-015-workspace-product-module-contract.md#amendment-2026-12-26-built-in-apps),
  a built-in app's records live in `aion-data`.

The accepted rule and the approved direction disagreed. This is the follow-up ADR that
ADR-019 asked for.

## Decision

1. **Twenty is optional.** No external CRM is the primary CRM, part of Core, or a
   condition for a release. A customer with no external CRM connected is in a normal,
   complete state.
2. **AION stores its own CRM records in `aion-data`.** CRM, Calendars and Conversations
   are approved built-in apps, and the ADR-015 rules for built-in app records apply.
   This lifts ADR-019's block on CRM tables for these three apps only.
3. **An external CRM connects through a provider-neutral contract.** AION's record is
   canonical. A provider's ID is only a reference on it. Differences are held for a
   person by default, never settled by last write wins.
4. **Disconnecting keeps AION's records and history.**
5. **Runtime stays the only way in.** Editing AION's own records is an authenticated
   Runtime write with revision history. Anything with an effect outside them, such as
   sending a message or writing to an external CRM, is a governed action.

### What stays from ADR-019

- Agents and products never reach a CRM database or raw API.
- Approvals, risk tiers, idempotency and the side-effect ledger stay mandatory for
  external CRM writes.
- GoHighLevel stays as the existing adapter, for migration and rollback.
- Providers can be swapped without rebuilding Core.
- No new CRM microservice.
- EspoCRM is a benchmark only.

### How to read older references

Where ADR-021 (item 7) and ADR-024 point to ADR-019 or the CRM-001 gates, their limits on
cutover and live writes still hold. The CRM-001 gates become acceptance tests for the
optional Twenty connector (AIO-109). They no longer gate the platform.

## Before real customer data

This ADR allows the tables. It does not say they are ready for customers. First:

1. **Personal sign-in.** Command Center signs in to Runtime as one principal today, so
   everyone who can open it sees the same records, including messages.
2. **Erasure that covers every copy.** The draft tables can erase a contact, but not from
   backups or team chat. Decide how those are handled.
3. **Backup and restore** of these records, tested.
4. **Tenant isolation** proven from Workspace to database.

## Alternatives Considered

- **Keep Twenty as the primary CRM.** Rejected: customers would depend on a second product
  for AION's core records, and releases would wait on its cutover.
- **Make Twenty optional, but keep CRM records out of AION.** Rejected: with no connector,
  a customer would have nowhere to keep records.
- **Give CRM its own store as a satellite.** Rejected while it passes the built-in app
  tests. File attachments, a worker of its own, or public booking pages would be the
  signal to look again.

## Consequences

### Positive

- One owner for customer records, and no required outside CRM.
- The ownership rule matches the approved apps.

### Negative

- `aion-data` now holds personal data and messages, which raises the cost of a mistake in
  access, backup or erasure.
- AION has to build and support its own CRM, calendar and messaging screens. ADR-019
  deferred this path for that reason.
- A connector needs conflict review, which is more work than letting one side win.

## Implementation Notes

- Review order for the open drafts: Data 39, then Runtime 90, then the Command Center pull
  request. Runtime 90 needs its Data version updated after Data 39 merges.
- Compare the record shapes in Data 39 with the connector contract in Core 41 before either
  merges. Data 39 has contacts, companies and opportunities. Core 41 has one customer kind.
- `aion-data` still says it holds no CRM tables (`README.md`). Update it with Data 39.

## Follow-up Decisions

- Which external CRM connector, if any, comes first.
- Public booking pages. They were not part of the built-in approval.
- The documents that still call Twenty primary or require its cutover, including CRM-001 and
  the GE-001 template. They are listed in the AIO-141 retirement manifest (Docs 129).
- GE-001 is unchanged and stays UNVERIFIED.
