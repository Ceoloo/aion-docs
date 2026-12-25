# Environments

AION separates environments so that work, data, and identities are isolated by
stage, and so that promotion to production is deliberate and governed.

Environment **infrastructure** is owned by `aion-infra`; this document defines
the **architectural expectations** environments must satisfy.

## Environment tiers

| Tier | Purpose | Data | Human gate to promote out |
|---|---|---|---|
| **Local / Dev** | Individual development and experimentation. | Synthetic / non-sensitive. | — |
| **Staging** | Integration and pre-production validation. | Non-production or masked. | Required per standard change process. |
| **Dedicated solo founder synthetic staging** | Explicit bounded experiment under [ADR-022](../adr/ADR-022-solo-founder-governance.md); not existing staging. | Synthetic only; no masked/copy of production data, customer or protected data. | Actual human founder scope/run/result approval with independent Astra technical/security evidence; no direct promotion. Standard production gates remain. |
| **Production** | Real customers, real outcomes. | Canonical, sensitive. | Required where policy demands. See [../governance/human-gates.md](../governance/human-gates.md). |

The exact set and names are finalized by `aion-infra` via an ADR; the invariants
below hold regardless.

## Isolation requirements

```mermaid
flowchart LR
    DEV["Dev"] -->|promote via change process| STG["Staging"]
    STG -->|promote via change process + gate| PROD["Production"]
    PROD -. "no path back into" .-> DEV
    classDef prod fill:#eee,stroke:#333;
    class PROD prod;
```

- **No cross-tier reach.** A lower environment must not be able to read or write
  a higher environment's canonical data or secrets.
- **Separate identities and secrets per environment.** Credentials are never
  shared across tiers. See [security-model.md](security-model.md).
- **Production data does not flow downward** except through an explicit,
  governed, and masked path.
- **Promotion is a governed change**, not a file copy. See
  [../governance/change-management.md](../governance/change-management.md).

For the named `solo-founder-synthetic-staging-v1` profile, dedicated project,
environment, scoped service identity, network, DB and migration/app roles,
fixture credentials, state/evidence storage and Environments protection must
be isolated and verified before use. The founder's signed actual run packet
sets enforceable total spend and resources, start/end and expiry, named
egress, exact candidate and previous staging rollback artifacts and restore
requirements. The only dollar-ceiling design exception is the one-off private
packet in [ADR-023](../adr/ADR-023-one-off-solo-staging-cost-target.md); hard
resource/time/network controls and independently armed teardown still apply.
No actual paid creation or execution is approved. No broad or production reach, real provider mutation, live
dispatch or credential reuse. This architectural profile does not configure
a provider setting or authorize provisioning; all actual controls must be
separately verified, and existing staging/production protections cannot be
weakened.

## Relationship to other layers

- **Security** — environment isolation is part of the least-privilege model.
- **Observability** — traces carry enough context to know which environment an
  action ran in.
- **Data** — canonical data lives in production; lower tiers use synthetic or
  masked data.

## Deferred choices

Cloud provider, environment topology, and networking specifics are **not** fixed
here. The required capability — **isolated, separately-credentialed environments
with governed promotion** — is documented; the implementation is selected by
`aion-infra` through an ADR when a mission requires it. Infrastructure supports
the architecture; it does not dictate it.

## Invariants

- **Environments are isolated by identity, secret, and data.**
- **Promotion is deliberate and governed.**
- **Production is the only home of canonical, sensitive data.**
