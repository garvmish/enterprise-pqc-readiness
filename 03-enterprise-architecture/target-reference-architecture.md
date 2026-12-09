# Enterprise PQC target reference architecture

## Logical flow

```mermaid
flowchart TB
  A[Cryptographic discovery] --> B[Enterprise crypto inventory]
  B --> C[Risk and data-lifetime classification]
  C --> D[Prioritisation and migration backlog]
  D --> E[Target crypto architecture]
  E --> F[Standards-based implementation pilots]
  F --> G[Interoperability, performance and security tests]
  G --> H[Phased production migration]
  H --> I[Continuous crypto governance]
  I --> B
  V[Vendor and managed-service evidence] --> B
  P[PKI, identity and key-management owners] --> E
  N[Network, cloud and application teams] --> F
```

## Architecture building blocks

1. **Discovery layer:** configuration collection, certificate inventory, source-code and dependency analysis, supplier questionnaires.
2. **Inventory and ownership:** central catalogue with system owner, algorithm, protocol, data classification, evidence and review date.
3. **Risk engine:** data lifetime, exposure, business criticality, upgrade lead time and vendor readiness.
4. **Cryptographic services:** approved algorithms, key management, HSM/CA capability and certificate lifecycle.
5. **Protocol and application transition:** TLS, IKEv2, SSH, code signing and application libraries.
6. **Assurance:** interoperability, performance, resilience, security testing and audit evidence.
7. **Governance:** exceptions, target dates, funding, risk acceptance and periodic reassessment.

## Design principles

- Prefer standardised NIST algorithms and standards-track protocol profiles.
- Make algorithm choice configurable and centrally governed where practical.
- Avoid custom cryptographic combinations.
- Maintain compatibility and downgrade protections according to the applicable protocol guidance.
- Treat key establishment and signatures as separate workstreams.
- Include suppliers and embedded devices in scope.
