# AI-assisted cryptanalysis: what it does and does not mean

AI can assist researchers with code analysis, mathematical exploration, test generation and identifying implementation or protocol weaknesses. That is important, but it is not equivalent to demonstrating that a deployed cryptographic system has been practically broken.

Keep four categories separate:

1. **Implementation vulnerability:** a bug, side channel, weak random-number generator or configuration error in a real system.
2. **Cryptanalytic result:** a new attack against a mathematical construction or protocol.
3. **Theoretical quantum algorithm:** a complexity improvement that may still require resources far beyond practical machines.
4. **Practical compromise:** a reproducible attack against a real deployed target under realistic resource and access assumptions.

When discussing recent research, link the original paper and statements from relevant standards bodies. Record what construction was studied, whether the result is classical or quantum, assumptions, resource estimates, and whether deployed standards are affected.

## Responsible communication

Prefer: "Recent research reinforces the need to assess cryptographic assumptions and accelerate standards-based migration."

Avoid: "AI has broken enterprise VPN encryption" unless a reproducible, independently validated demonstration supports that exact claim.

For the enterprise VPN context, separate:
- IKE key establishment and authentication (public-key dependencies).
- ESP payload encryption (typically symmetric).
- Certificates, signatures and trust infrastructure.
- Product-specific implementation and protocol support.

See NIST and national cybersecurity agency statements in the references directory. Re-check dates and source status before reusing this page in public communications.
