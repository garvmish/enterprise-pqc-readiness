# Cloud and network assessment

Cloud provider services and network products evolve independently. Use this directory as an assessment checklist, not as a claim that a service supports a particular PQC algorithm.

For every service, record:
- Service, region, SKU/tier and exact version where applicable.
- Cryptographic function (key exchange, signature, encryption, hashing).
- Configured and negotiated algorithms.
- Whether the crypto is customer-controlled or provider-managed.
- Official documentation URL and date checked.
- Written vendor confirmation for non-public or ambiguous details.
- Upgrade path, customer action, limitations and target availability.

## Cloud workstreams

- Public and private TLS endpoints.
- Site-to-site and client VPN.
- Private connectivity and interconnects.
- Managed certificates and private CA.
- KMS/HSM and key import/export.
- Kubernetes ingress, service mesh and workload mTLS.
- Managed databases, storage and application runtimes.
- Backup, archive and data replication paths.

See provider-specific checklists in this directory.
