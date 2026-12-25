# Change Management

How changes reach production. Change management ties together
[risk levels](risk-levels.md), [human gates](human-gates.md), and
[environments](../architecture/environments.md) into one governed path.

## The path to production

```mermaid
flowchart LR
    M["Mission / requirement"] --> CH["Change proposed"]
    CH --> REV["Review<br/>(standards + ADR if significant)"]
    REV --> VAL["Validate in lower environment"]
    VAL --> RISK{"Risk level?"}
    RISK -->|R0/R1| SHIP["Promote"]
    RISK -->|R2/R3| GATE["Human gate"]
    GATE --> SHIP
    SHIP --> PROD["Production"]
    PROD --> OBS["Observed + outcomes recorded"]
```

## Principles

- **Change is tied to a mission or a stated requirement.** No production change
  exists without a reason recorded somewhere traceable.
- **Architecturally significant changes require an ADR.** Boundary, ownership,
  cross-repo contract, or vendor-selection changes are recorded before they
  ship. See [../adr/README.md](../adr/README.md).
- **Critical changes pass the sovereignty acceptance gate** (or are explicitly
  classified as optional non-proprietary external functions). See
  [../architecture/sovereign-intelligence-doctrine.md](../architecture/sovereign-intelligence-doctrine.md)
  and [ADR-016](../adr/ADR-016-sovereign-intelligence-doctrine.md).
- **Promotion is governed, not a copy.** Moving to a higher environment follows
  the promotion path with the isolation guarantees of
  [environments.md](../architecture/environments.md).
- **Risk decides the gate.** R3 (and R2 where policy requires) changes need
  human approval before they reach production.
- **Every change is observable.** The change and its outcome are traceable.

## Dedicated solo-founder synthetic staging

[ADR-022](../adr/ADR-022-solo-founder-governance.md) defines a limited alternate
review procedure for a named isolated synthetic-only **nonproduction** profile.
Separate Astra technical/security reviews are evidence, not human approvals.
The sole founder must be the verified human operator and authorized maintainer,
approve the exact bounded payload before execution and record the actual
post-probe decision. Enforce hard cost/window/network/rollback controls and
provider protections. [ADR-023](../adr/ADR-023-one-off-solo-staging-cost-target.md)
allows a single, privately scoped cost-alert target exception to the dollar
ceiling only. The separately reviewed exact paid plan and all other limits
remain required; no active release approval, environment setting, target,
credential or expense is authorized by the ADR. Production, ordinary staging,
customer/protected data and real external writes retain existing stricter
independent human controls.

## What "significant enough for an ADR" means

Record an ADR when a change:

- alters a **repository boundary** or **ownership**;
- changes a **cross-repo contract** (event, data, or API);
- **selects or replaces a vendor/technology** previously left open;
- changes a **governance rule** (a permission model, a gate policy, a risk
  mapping);
- weakens or exceptions the **sovereignty doctrine** (IP exposure, offline
  core, mandatory vendor dependency) — time-bounded exception ADRs only.

Routine, reversible, in-boundary changes do **not** need an ADR — do not create
ADR noise.

## Rollback and reversibility

- Prefer changes that are **reversible by design**, especially destructive ones.
- Destructive and irreversible changes are **R3** and gated. See
  [risk-levels.md](risk-levels.md).

## Invariants

- **No production change without a traceable reason.**
- **Significant changes are ADR-backed before shipping.**
- **Risk-appropriate gates precede production.**
- **Promotion is governed and observable.**
