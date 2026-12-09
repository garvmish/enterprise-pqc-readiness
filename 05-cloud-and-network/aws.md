# AWS PQC assessment checklist

Assess the current AWS service configuration and current AWS documentation for the exact region and service.

- Site-to-site VPN and Client VPN: identify IKE version, tunnel options, authentication and customer gateway dependencies.
- Direct Connect: distinguish private connectivity from the cryptographic protection applied by applications or overlays.
- ACM and private CA: assess certificate algorithm/profile and relying-party compatibility.
- KMS and CloudHSM: obtain current algorithm, key type, HSM firmware and roadmap details.
- ALB/NLB, CloudFront, API Gateway and ingress: inventory TLS termination and client compatibility.
- EKS: assess ingress, service mesh, workload mTLS, image signing and control-plane dependencies.
- Databases and storage: distinguish at-rest encryption from in-transit TLS.

Do not assume that a managed service exposes its underlying cryptographic implementation for customer selection. Record "provider-managed / confirmation required" where details are not public.
