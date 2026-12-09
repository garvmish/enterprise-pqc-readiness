# TLS and certificate discovery

## What to inspect

- TLS versions and negotiated cipher suites.
- Key exchange group (for example, classical ECDHE).
- Server and client certificate public-key algorithms and sizes.
- Signature algorithms and certificate chain.
- TLS termination points: CDN, WAF, load balancer, ingress, API gateway and application.
- Internal TLS/mTLS between workloads.
- Client compatibility, libraries and embedded devices.

## Important distinction

A TLS cipher suite name does not always tell the complete story about certificate signatures or key exchange. Capture the negotiated group and inspect the certificate chain separately.

## Evidence to collect

- Endpoint and owner.
- Date/time and test location.
- TLS version, cipher suite and key exchange group.
- Leaf and intermediate certificate algorithms.
- TLS termination product and exact version.
- Whether the endpoint is public, partner-facing or internal.
- Vendor statement on PQC/hybrid support and supported profiles.

See the safe commands in [hands-on labs](../04-hands-on-labs/README.md). Only test systems you own or are authorised to assess.
