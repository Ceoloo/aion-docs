# RFC-SEC-002 Policy Kernel

P0 proposed. Decisions ALLOW, DENY, REQUIRE_APPROVAL, REQUIRE_QUORUM, REQUIRE_ISOLATION, REQUIRE_REDACTION. Inputs: verified actor, mission, capability, resource, environment, policy version. Output: decision ID, reason, expiry, obligations. Default deny and fail closed. Runtime enforces; policy engine never executes. Test explicit deny precedence, stale policy, missing identity and unavailable policy service.

Review-only architecture proposal. No implementation or production authorization.
