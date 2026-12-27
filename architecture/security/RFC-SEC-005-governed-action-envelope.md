# RFC-SEC-005 Governed Action Envelope

P0 proposed. Versioned envelope: action_id, tenant_id, actor_id, mission_id, capability, resource, environment, payload_hash, nonce, issued_at, expires_at, policy_version, signature/key_id. Runtime verifies signature, audience, expiry, nonce uniqueness and payload binding before state change. Canonical serialization and key rotation TBD. Test tampering, replay, wrong audience and expired signatures.

Review-only architecture proposal. No implementation or production authorization.
