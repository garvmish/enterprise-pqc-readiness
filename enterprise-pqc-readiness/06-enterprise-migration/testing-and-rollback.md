# Testing and rollback checklist

## Before testing

- Approved change and test plan.
- Isolated lab or authorised pilot.
- Exact firmware, software, library and configuration versions recorded.
- Both endpoints and dependencies identified.
- Baseline performance and behaviour captured.

## Security and interoperability

- Negotiated algorithm/profile confirmed on both peers.
- Authentication and trust chain independently validated.
- Downgrade and negotiation failure behaviour reviewed.
- Certificate issuance, renewal and revocation tested where relevant.
- Logs and monitoring capture useful algorithm and failure information.

## Operational testing

- Latency, CPU, memory and throughput.
- MTU, fragmentation and packet loss.
- Rekey and long-duration stability.
- HA failover, restart and recovery.
- Partner compatibility and client diversity.

## Rollback

- Known-good configuration backed up securely.
- Rollback trigger and decision owner defined.
- Both endpoints can be returned to a mutually compatible approved state.
- Rollback tested, not merely documented.
- Residual risk and temporary exceptions recorded.

Never disable security controls or weaken production cryptography merely to make a pilot interoperate.
