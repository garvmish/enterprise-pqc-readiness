# IPsec/IKEv2 assessment

## Separate the layers

| Layer | Typical role | PQC planning question |
|---|---|---|
| IKEv2 key exchange | Establishes keying material for the IKE/Child SAs | Which DH/ECDH groups are configured and negotiated? Is a standards-based PQ/hybrid profile supported? |
| IKE authentication | Authenticates peers | Are RSA/ECDSA certificates or signatures used? What is the future certificate/signature plan? |
| IPsec ESP | Protects payload traffic | Which symmetric encryption and integrity algorithms are used? |
| PKI | Issues and validates certificates | Can the CA, HSM, enrollment, revocation and endpoints support the required transition? |
| Operations | Rekey, failover, monitoring and logging | Can changes be rolled out consistently and safely across both peers? |

## Inventory every tunnel

Capture:
- Local and remote gateway, owner and business purpose.
- IKE version and authentication method.
- Configured and negotiated DH groups.
- ESP encryption and integrity algorithms.
- Certificate type, issuer and expiry.
- Tunnel criticality, traffic sensitivity and retention requirements.
- Gateway model, software/firmware and support lifecycle.
- Partner dependencies and maintenance windows.

## IKEv2 standards context

RFC 9242 defines the IKEv2 Intermediate Exchange mechanism. RFC 9370 defines multiple key exchanges in IKEv2. These are protocol building blocks; they do not by themselves guarantee a particular vendor's PQC implementation or production interoperability.

## Migration cautions

- Both peers must support a compatible exchange and configuration.
- Confirm exact vendor release, licensing, platform and interoperability matrix.
- Evaluate packet size, fragmentation, MTU, throughput, CPU, rekey behaviour and HA failover.
- Test certificate authentication separately from key establishment.
- Maintain a tested rollback configuration.
- Do not assume a PQ/hybrid key exchange makes the whole VPN or PKI quantum-resistant.

## Acceptance criteria for a pilot

- Negotiated exchange verified from logs or packet capture.
- Both endpoints use the intended profile.
- Authentication and certificate path documented.
- Performance and MTU tested under representative load.
- Rekey, failover and recovery tested.
- Monitoring and rollback validated.
- Vendor and security architecture approvals recorded.
