# Azure PQC assessment checklist

Assess the current service configuration and Microsoft documentation for the exact region, SKU and feature.

- VPN Gateway: identify IKE/IPsec policies, authentication and peer compatibility.
- ExpressRoute: do not confuse private connectivity with end-to-end cryptographic protection; assess overlays and application TLS.
- Key Vault and Managed HSM: confirm current key types, signing algorithms, HSM capabilities and roadmap.
- Application Gateway, Front Door and API Management: inventory TLS termination and client compatibility.
- AKS: assess ingress, service mesh, workload mTLS, image signing and node/OS dependencies.
- App Services, databases and storage: review TLS, certificate and at-rest encryption dependencies.

For provider-managed cryptography, seek explicit service documentation or written confirmation. Do not infer PQC support from a general Azure security statement.
