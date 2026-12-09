# Enterprise PKI transition

A key-establishment migration does not automatically transition enterprise identity and signatures.

## PKI components to assess

- Root and intermediate certificate authorities.
- Issuance profiles and certificate templates.
- HSM support and firmware.
- Enrollment protocols and device management.
- Certificate path validation in operating systems, browsers, appliances and applications.
- OCSP, CRLs, timestamping and archival validation.
- Code signing, document signing and firmware update chains.
- External partner trust and cross-certification.

## Transition approach

1. Inventory certificate use and relying parties.
2. Identify where public-key signatures are used for identity or integrity.
3. Obtain CA/HSM and platform roadmaps.
4. Pilot algorithm and certificate profiles in a segregated test PKI.
5. Test chain building, revocation, renewal, rollover and recovery.
6. Plan coexistence and migration windows.
7. Update operational procedures, monitoring and incident response.

Use the exact NIST and IETF profiles adopted by your organisation. Do not create proprietary certificate profiles without a standards and interoperability review.
