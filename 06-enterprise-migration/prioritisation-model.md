# Prioritisation model

Use a transparent scoring model as a planning aid, not as a mathematically precise prediction of quantum attack timing.

Score each dimension from 1 (low) to 5 (high):

| Dimension | 1 | 5 |
|---|---|---|
| Data sensitivity/lifetime | Public or short-lived | Highly sensitive and long-lived |
| Exposure | Isolated/local | Internet-facing or externally traversing |
| Public-key dependency | None identified | Critical RSA/ECC/DH dependency |
| Business criticality | Low impact | Mission-critical |
| Migration lead time | Easy software change | Long hardware/supplier lifecycle |
| Supplier uncertainty | Confirmed supported path | No roadmap or evidence |

A simple sum can help sort the backlog, but document rationale and confidence. Unknown values should trigger discovery rather than automatically receive a low score.

## Suggested priority bands

- **Immediate discovery:** long-lived sensitive data, exposed links, unclear crypto dependencies.
- **Plan and pilot:** critical systems with identified public-key dependencies and a plausible vendor path.
- **Lifecycle alignment:** systems with long hardware/software refresh cycles.
- **Monitor:** low-sensitivity or low-exposure systems, with periodic reassessment.

The organisation's risk appetite and regulatory context determine final priorities.
