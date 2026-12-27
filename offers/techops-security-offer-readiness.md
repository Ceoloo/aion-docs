# TechOps Security Offers: Readiness Evidence

- **Status:** Draft for review (AIO-52). Internal companion to the
  [offer page](techops-security-offer-ladder.md).
- **Checked:** 2026-12-27, against repository contents and open issues. No live
  system was checked.

A design document is not evidence that something works. An offer moves up only
when the missing proof below is linked here.

## Evidence by offer

| Offer | Label | What the repos show | Missing proof |
|---|---|---|---|
| Audit | Can be delivered today | [Scorecard](techops-security-agent-readiness-audit.md), [client pack](techops-governance-security-infrastructure-audit-v2.md), and one completed run on AION ([2026-10-06](aion-customer-zero-security-baseline-2026-10-06.md)). Done by hand. | A client delivery. The one run covers A to L, so the governance score and full client pack are untested. |
| Foundation | Needs staging proof first | Written steps for [identity](techops-ai-era-identity-protection.md) and [remote access](techops-authentication-path-verification.md) | A recorded run on a test tenant, with refusal tests. Written delivery steps for devices, network, cloud and backup. |
| Secure AI execution | Not ready to sell | [Contract](../architecture/secure-execution-layer-v1.md), code and automated tests | [AIO-136](https://linear.app/aion-empire/issue/AIO-136) local proof, then every item in [AIO-55](https://linear.app/aion-empire/issue/AIO-55): staging suite, approved canary, revoke test. [Staging approval](../.aion/evidence/AIO-121/staging-approval-packet.md) reads NOT APPROVED. |
| Continuous assurance | Not ready to sell | [Design](../architecture/continuous-assurance-v1.md) (AIO-47), 37 catalog checks, 6 with a prototype connector | Durable evidence storage, client connectors, alert routing, a month run on AION itself. [Full list](continuous-assurance-managed-service.md#11-before-the-first-client). |
| Vertical add-ons | Needs staging proof first (audit questions) | Three overlays with score tables | One recorded dry run each. AI and monthly parts wait for offers 3 and 4. |

### Notes on continuous assurance

- The six connected checks are `CA-AG-01` to `CA-AG-04`, `CA-RT-01` (partial) and
  `CA-RV-02`. The other 31 return `unknown`.
- Runtime keeps evidence in process memory, so it is lost on restart.
- `CA-RT-01` can pass without a live off switch behind it. Runtime assumes the
  switch is available unless the caller says otherwise, and accepts health
  values from the caller. Do not use it as client evidence yet.
- `aion-security` main holds only a README. One sign-in check that reads an
  exported file sits on an unmerged branch.

### AION's own score

The one audit run put AION at 68 of 141, "Assist-ready", with the credentials
hard stop failed (5, needs 6). Tell a client this if they ask whether we meet our
own standard.

## Prices

All prices are blank in the offer page. That is a decision for Loo.

- No price for any of these five offers is on main today.
- [Security Operations Lite](techops-security-operations-lite.md#pricing-posture)
  has existing pricing principles without amounts. Unchanged.
- Existing dollar ranges in the
  [data licensing spec](aion-data-sovereignty-licensing-execution-spec.md) belong
  to a different offer. Unchanged, and not to be reused here.
- The [2026-11-10 readiness record](../roadmap/growth-blockers-readiness-2026-11-10.md#authorization-summary-decision-trail)
  says external quoting from the rate card is not authorized.

"Can be delivered today" describes the work. It does not lift that quoting hold.

## Wording to settle

- **Domain M means two things.** It is supply-chain trust in the
  [scorecard](techops-security-agent-readiness-audit.md) and governance ownership
  in [Audit v2](techops-governance-security-infrastructure-audit-v2.md). Use the
  names, not the letter, until one is renamed.
- Audit v2 says scores are taken against standard `v1.0`. The
  [standard](../architecture/security-infrastructure-standard-v1.md) is at 1.1.
- Component ownership ([ADR-021](../adr/ADR-021-sovereign-agent-platform-boundaries.md)): Sentinel verifies identity, Core owns policy and
  approvals, Runtime executes. Offers should not describe Sentinel as setting
  policy.
