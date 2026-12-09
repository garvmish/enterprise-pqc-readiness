# Classical cryptography vs post-quantum cryptography

## The problem

Today's public-key systems rely on mathematical problems believed to be difficult for classical computers. A sufficiently capable, fault-tolerant quantum computer running Shor's algorithm could solve the integer-factorisation and discrete-logarithm problems that underpin RSA and common elliptic-curve systems.

PQC uses mathematical constructions designed to resist known classical and quantum attacks. It is intended to run on conventional computing platforms; it does not require a quantum computer.

## Do not mix up the cryptographic functions

| Function | Common examples today | PQC transition consideration |
|---|---|---|
| Key establishment | DH, ECDH, RSA key transport | Introduce standardised PQ key establishment such as ML-KEM, through supported protocols |
| Digital signatures | RSA, ECDSA, EdDSA | Evaluate ML-DSA or SLH-DSA and certificate/PKI ecosystem support |
| Symmetric encryption | AES-128/256, ChaCha20 | Remains useful; assess key sizes and implementation guidance |
| Hashing | SHA-256, SHA-384, SHA-3 | Generally remains useful; quantum impact differs from public-key cryptography |

## Standardised NIST algorithms

- **FIPS 203 / ML-KEM:** key encapsulation based on module-lattice cryptography.
- **FIPS 204 / ML-DSA:** digital signatures based on module-lattice cryptography.
- **FIPS 205 / SLH-DSA:** stateless hash-based digital signatures.

Use the NIST publications linked in [official references](../references/official-standards-and-guidance.md) as the authoritative specifications.

## What should an enterprise do?

1. Establish a cryptographic inventory.
2. Identify public-key algorithms and where they are used.
3. Classify information by sensitivity and required confidentiality lifetime.
4. Identify systems with long procurement, upgrade or replacement cycles.
5. Ask vendors for dated, version-specific PQC roadmaps and interoperability evidence.
6. Pilot standards-based migration in a controlled environment.

## Common misconception

"Just increase the key size" is not a complete PQC strategy. RSA/ECC key-size increases do not address the underlying quantum algorithmic risk. Enterprises need a transition to suitable quantum-resistant algorithms and protocols, plus crypto agility and operational planning.
