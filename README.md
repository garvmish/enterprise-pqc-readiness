# Enterprise Post-Quantum Cryptography (PQC) Readiness

**A practical architecture and migration playbook for enterprise security, cloud, network and platform teams.**

This repository helps organisations understand post-quantum cryptography (PQC), discover cryptographic dependencies, assess exposure, prioritise systems, run controlled experiments and plan a phased migration.

> **Scope and caution:** This is an educational architecture resource, not a certification, product compatibility statement or production deployment guide. PQC support changes quickly. Validate algorithms, protocol profiles, product versions, firmware, interoperability and regulatory requirements with the relevant standards body and vendor before making production changes.

## Why this matters

Large-scale, fault-tolerant quantum computers could undermine widely used public-key cryptography such as RSA and elliptic-curve cryptography. This creates a long-term confidentiality risk for information that is captured today and needs to remain secret for many years ("harvest now, decrypt later").

This does **not** mean that AI models have broken enterprise VPN encryption, or that deployed AES encryption has been practically defeated. AI-assisted cryptanalysis, theoretical quantum algorithms and practical attacks are different things. Keep claims tied to published evidence.

## What you will find

| Area | Purpose |
|---|---|
| [01 - Fundamentals](01-pqc-fundamentals/) | Explain PQC, the quantum threat and AI-assisted research accurately |
| [02 - Discovery](02-cryptographic-discovery/) | Build an inventory of algorithms, protocols, certificates and owners |
| [03 - Architecture](03-enterprise-architecture/) | Define target-state principles and enterprise patterns |
| [04 - Hands-on labs](04-hands-on-labs/) | Safely inspect TLS and certificates in a test environment |
| [05 - Cloud and network](05-cloud-and-network/) | Assess cloud, VPN and network dependencies |
| [06 - Migration](06-enterprise-migration/) | Prioritise, pilot, migrate and govern the transition |
| [Templates](templates/) | Inventory, risk register, vendor questionnaire and ADR |
| [References](references/) | Standards and authoritative guidance |

## Start here: a practical sequence

1. Read [PQC fundamentals](01-pqc-fundamentals/classical-vs-pqc.md).
2. Agree the scope and owners for a cryptographic discovery exercise.
3. Populate the [cryptographic inventory](templates/cryptographic-inventory.csv).
4. Use the [assessment methodology](02-cryptographic-discovery/discovery-methodology.md) to identify public-key dependencies and long-lived sensitive data.
5. Prioritise systems using the [risk register](templates/risk-register.csv) and [prioritisation model](06-enterprise-migration/prioritisation-model.md).
6. Ask suppliers the questions in the [vendor questionnaire](templates/vendor-questionnaire.md).
7. Design and test a controlled pilot before changing production systems.

## Core algorithm terminology

- **ML-KEM** (FIPS 203): key-encapsulation mechanism used to establish shared secrets.
- **ML-DSA** (FIPS 204): digital signature algorithm.
- **SLH-DSA** (FIPS 205): stateless hash-based digital signature algorithm.
- **Hybrid key establishment:** combines classical and post-quantum mechanisms under a defined protocol profile. It must be implemented and negotiated correctly by both endpoints; simply enabling two algorithms independently does not create a secure hybrid.

Do not confuse key establishment, digital signatures, symmetric encryption and hashing. They solve different problems and require different migration plans.

## Architecture principles

1. **Discover before replacing.** Inventory cryptographic use, not just products that advertise encryption.
2. **Prioritise by data lifetime and exposure.** Confidentiality risks may matter now when sensitive traffic can be recorded and retained.
3. **Design for crypto agility.** Avoid hard-coded algorithms and make future changes manageable.
4. **Use standardised algorithms and protocol profiles.** Avoid home-grown cryptography and unreviewed vendor-specific combinations.
5. **Test interoperability and performance.** Key and signature sizes, handshake behaviour, MTU, fragmentation, throughput and device constraints can matter.
6. **Treat identity and authentication separately.** A PQ key exchange does not automatically make certificates, signatures, device identity or the full trust chain quantum-resistant.
7. **Maintain rollback and exception processes.** Migration must preserve availability and security.
8. **Track evidence.** Record exact product, version, configuration, vendor documentation and date checked.

## Important VPN distinction

For a typical IPsec/IKEv2 deployment:
- DH/ECDH key agreement and RSA/ECDSA authentication are public-key dependencies that need a quantum-readiness plan.
- ESP data encryption such as AES-256 is symmetric cryptography and is not threatened in the same way by Shor's algorithm.
- A PQ-capable key exchange alone does not prove the complete VPN authentication and certificate lifecycle is PQ-ready.
- IKEv2 extensions and vendor implementations must be assessed against exact versions and supported profiles.

See [IPsec/IKEv2 assessment](02-cryptographic-discovery/ipsec-ikev2-assessment.md) and [VPN migration guidance](05-cloud-and-network/vpn-migration.md).

## What this repository does not claim

- It does not claim that AI has broken RSA, AES-256 or deployed enterprise VPNs.
- It does not claim that a cryptographically relevant quantum computer is currently available.
- It does not certify any cloud service, firewall or VPN gateway as PQC-ready.
- It does not recommend changing production cryptographic settings without vendor validation, testing and change control.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Corrections and evidence-backed vendor updates are welcome.

## Licence

MIT. See [LICENSE](LICENSE). Standards documents and linked third-party material remain subject to their own terms.
