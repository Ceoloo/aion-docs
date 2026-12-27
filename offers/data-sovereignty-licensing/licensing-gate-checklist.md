# Licensing Gate Checklist (G1–G8)

- **Status:** Draft template for review (v0.1)
- **Linear:** [AIO-98](https://linear.app/aion-empire/issue/AIO-98)
- **Date:** 2026-12-27
- **Gates defined in:** [execution spec](../aion-data-sovereignty-licensing-execution-spec.md) §7. If the two differ, the spec wins

Every engagement must pass all eight before any referral or transfer. The rules
are the spec's. The evidence prompts are suggestions for collecting proof, and
the legal rules behind G1, G2, G4, G5 and G6 wait on AIO-91.

## How to use it

- Fill in one checklist per data class, per proposed recipient.
- `Pass` needs evidence, a name and a date. Anything else is `Not passed`.
- "The client said so" is a note, not evidence.
- Link to evidence in the client's workspace. Do not paste records here.
- There is no "not applicable". If a gate seems not to apply, write why as the
  evidence and have the reviewer pass it.
- If the data, recipient or terms change, start again.

| Field | Value |
|---|---|
| Client code / agreement id | |
| Data class (registry asset id) | |
| Proposed recipient | |
| Checklist started | |

## Gates

| Gate | Rule | Evidence to attach | Evidence link | Result | Checked by | Date |
|---|---|---|---|---|---|---|
| **G1 Ownership** | Document who owns or controls rights to each dataset class | Who created it; employment, contractor or vendor terms that decide ownership. **[Lawyer]** | | Pass / Not passed | | |
| **G2 Third-party confidentiality** | Review client, vendor, employee and customer agreements | List of agreements read and any limiting terms; list of those not found. **[Lawyer]** | | Pass / Not passed | | |
| **G3 Minimization** | Collect metadata before requesting actual records | Dated questionnaire; written authorisation, dated later, if records were viewed | | Pass / Not passed | | |
| **G4 De-identification** | Residual identifier and re-identification risk tested | Test method, sample size, what was found, who ran it, inside the client's systems. **[Lawyer]** | | Pass / Not passed | | |
| **G5 License terms** | Duration, exclusivity, sublicensing, training rights and termination reviewed | Contract version and a note on each of the five terms. **[Lawyer]** | | Pass / Not passed | | |
| **G6 Marketing compliance** | Suppression lists, honest claims, CAN-SPAM and applicable law | Suppression check date; copy of messages sent; claim review. **[Lawyer]** | | Pass / Not passed | | |
| **G7 Security** | Encryption, access restriction, decision logging, transfer governance | Encryption in storage and transfer; access list; decision log; transfer plan naming one recipient | | Pass / Not passed | | |
| **G8 Human authorization** | Explicit approval for every release | Signed approval naming the data, recipient, contract and approver, for this release only | | Pass / Not passed | | |

## Result

- [ ] All eight passed, with evidence, for this data class and this recipient
- [ ] The client's authorised person consented in writing to this referral or release
- [ ] The client was told in writing that model training may not be reversible

If any box is empty, **do not refer and do not transfer.**

| Role | Name | Decision | Date |
|---|---|---|---|
| Client's authorised person | | Approve / Refuse | |
| AION reviewer (not the preparer) | | Approve / Refuse | |
| Counsel, where a **[Lawyer]** point is open | | Cleared / Not cleared | |

Who else must sign is open until AIO-91 and AIO-100 are decided. G8 covers one
release. A second release needs a new approval.

All transfers are manual until Runtime GE-001 is certified (spec §5).
