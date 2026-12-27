# RFC-SEC-010 Secret Broker Interface

P0 proposed. Agent requests capability, Runtime authorizes, broker resolves short-lived scoped credential or gateway performs operation without exposing raw secret. Separate environments and tenants, rotate/revoke, record metadata only. Evaluate backend abstraction. Test secret leakage in logs, prompts and traces; expired credential and revoked access.

Review-only architecture proposal. No implementation or production authorization.
