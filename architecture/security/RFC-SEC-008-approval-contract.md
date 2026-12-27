# RFC-SEC-008 Approval Contract

P0 proposed. Approval binds exact action/payload hash, scope, approver, tenant, policy version, expiry and single-use or explicit bounded reuse. Quorum must use distinct authorized approvers. Runtime consumes valid approval only; UI submits through Runtime. Reject stale, replayed, altered and self-approved requests where policy forbids.

Review-only architecture proposal. No implementation or production authorization.
