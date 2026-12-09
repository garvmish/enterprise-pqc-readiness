# Quantum threat model for enterprise cryptography

## Threat statement

A future cryptographically relevant, fault-tolerant quantum computer could threaten widely deployed public-key algorithms. The timing is uncertain. Migration can take years because cryptography is embedded in applications, protocols, hardware, managed services, certificates and supplier products.

## Assets to consider

- Confidential data in transit and at rest.
- Long-lived intellectual property, personal data, regulated records and strategic information.
- Authentication and signing trust chains.
- Software and firmware update mechanisms.
- VPN, remote access, TLS, SSH, PKI and service-to-service communication.
- Archives and backups that may remain sensitive for decades.

## Adversary scenarios

| Scenario | Why it matters | Planning response |
|---|---|---|
| Harvest now, decrypt later | Encrypted traffic is collected and retained for future decryption | Prioritise long-lived sensitive traffic and exposed links |
| Future impersonation | Quantum attacks may undermine vulnerable public-key signatures | Plan signature, certificate, PKI and code-signing transition |
| Supplier dependency | A service provider may control cryptographic implementation and upgrade timing | Obtain supplier roadmaps, evidence and contractual commitments |
| Long-lived equipment | Network appliances and embedded devices may not be easily upgraded | Identify refresh cycles and compensating controls |
| Crypto-agility failure | Algorithms are hard-coded or deeply coupled to applications | Refactor dependencies and test algorithm agility |

## Risk assessment dimensions

Rate each system on:
- Data sensitivity and confidentiality lifetime.
- External exposure and likelihood of traffic collection.
- Public-key algorithm dependency.
- System criticality and business impact.
- Replacement/upgrade lead time.
- Vendor readiness and interoperability.
- Ability to change cryptography without application redesign.

Do not assign a precise "quantum break date" unless an authoritative, current source supports it. Use scenario-based planning and revisit assumptions.
