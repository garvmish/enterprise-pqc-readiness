# Enterprise VPN migration playbook

## Phase 1: discover

Build a tunnel inventory covering both endpoints, owner, business purpose, IKE version, authentication, configured and negotiated key exchanges, ESP transforms, certificates, firmware and partner dependencies.

## Phase 2: classify

Prioritise by:
- Sensitivity and confidentiality lifetime of traffic.
- External exposure and potential for traffic collection.
- Business criticality and outage tolerance.
- Gateway lifecycle and replacement lead time.
- Partner readiness and number of tunnels affected.

## Phase 3: validate product support

Ask each vendor for:
- Exact product models and software releases supporting the required PQ/hybrid profile.
- Protocol standard/profile and algorithm identifiers.
- Whether support covers IKE key exchange, peer authentication, certificates and management plane.
- Interoperability matrix with other vendors.
- Limitations, licensing, performance and upgrade prerequisites.
- Logging, monitoring and rollback guidance.

## Phase 4: pilot

Select a low-risk but representative tunnel. Test:
- Negotiation and peer compatibility.
- Authentication and certificate validation.
- MTU, fragmentation, throughput and latency.
- Rekey, HA failover and recovery.
- Logging, alerting and troubleshooting.
- Rollback to the approved baseline.

## Phase 5: phased rollout

Group tunnels by vendor pair, criticality, region and change window. Update both peers under coordinated change control. Monitor failures and retain an exception process.

## Do not overlook

A hybrid/PQ key exchange does not automatically transition IKE authentication, PKI, certificates, management access or all cryptographic dependencies. Assess each separately.
