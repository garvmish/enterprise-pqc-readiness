# GCP PQC assessment checklist

Assess the current service configuration and Google Cloud documentation for the exact region, product and feature.

- Cloud VPN: identify IKE version, cipher/integrity configuration, peer support and authentication.
- Cloud Interconnect: distinguish private connectivity from cryptographic protection; assess overlays and application TLS.
- Certificate Authority Service and Certificate Manager: review certificate profiles, key algorithms and relying-party support.
- Cloud KMS and Cloud HSM: verify current supported key purposes and algorithms.
- External/Application Load Balancers and API endpoints: inventory TLS termination.
- GKE: assess ingress, service mesh, workload mTLS, image signing and node dependencies.
- Managed databases and storage: review in-transit and at-rest encryption dependencies.

Record evidence and date checked. Where support is not explicitly documented, mark it unknown and ask the provider.
