# Hybrid key establishment

## Concept

A hybrid key-establishment design combines a classical mechanism and a post-quantum mechanism according to a defined protocol specification. The intent is to retain security if one component remains secure, subject to the security properties and combiner defined by the relevant standard/profile.

## What hybrid does not mean

- It is not simply enabling two unrelated algorithms.
- It is not a replacement for authentication or certificate migration.
- It does not guarantee compatibility between arbitrary products.
- It does not remove the need for cryptographic agility and lifecycle management.

## Design checklist

- Identify the exact protocol and standard/profile.
- Confirm algorithm identifiers and key derivation/combiner behaviour.
- Verify both peers and intermediaries support the same profile.
- Validate certificate and signature dependencies separately.
- Test downgrade handling, negotiation failure and logging.
- Measure message sizes, fragmentation, latency and CPU.
- Document vendor support and version-specific limitations.

For TLS and IKEv2, follow the relevant IETF standards and vendor implementation guidance. Do not copy experimental settings into production.
