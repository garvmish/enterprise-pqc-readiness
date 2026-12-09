# Cryptographic discovery methodology

## Objective

Build an evidence-backed inventory of where cryptography is used, which algorithms and protocols are negotiated, who owns the dependency, and how difficult it will be to change.

## Scope

Include:
- Network: IPsec/IKEv2, TLS termination, remote access, load balancers, service meshes.
- Identity and PKI: CA hierarchy, certificates, signing, smart cards, HSMs, OCSP/CRL.
- Applications: libraries, SDKs, hard-coded algorithms, JWT/JWS, database drivers.
- Infrastructure: SSH, code signing, firmware signing, backup encryption.
- Cloud: managed certificates, KMS/HSM, gateways, managed databases and platform services.
- Suppliers: SaaS, payment providers, partner links, managed security services.

## Discovery workflow

1. **Set scope:** agree business units, regions, environments and owners.
2. **Collect evidence:** configuration exports, certificate inventories, software bills of materials, source-code searches, network diagrams and supplier statements.
3. **Identify algorithms:** distinguish key exchange, authentication/signature, symmetric encryption and hashing.
4. **Map dependencies:** identify endpoint pairs, trust chains, libraries, hardware and third parties.
5. **Classify data:** sensitivity, retention and confidentiality lifetime.
6. **Assess changeability:** patch path, lifecycle, downtime tolerance, capacity and vendor support.
7. **Validate:** confirm observed configuration against negotiated behaviour and authoritative product documentation.
8. **Record gaps:** unknown algorithms and undocumented dependencies are findings, not blanks to ignore.

## Evidence quality

Use the following evidence labels:
- **Observed:** captured from live/test negotiation or actual configuration.
- **Vendor-confirmed:** official documentation or written vendor response for exact version.
- **Inferred:** based on architecture or product family, not verified in the deployed instance.
- **Unknown:** evidence not yet available.

Record collection date and source for every finding. Do not infer PQC support from a generic marketing statement.
