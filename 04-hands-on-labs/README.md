# Hands-on labs

These exercises are intentionally read-only and suitable for systems you own or are authorised to test. They help collect baseline evidence; they do not prove PQC readiness.

## Lab 1: inspect a PEM certificate

```bash
openssl x509 -in certificate.pem -text -noout
```

Record the public-key algorithm, key size/curve, signature algorithm, issuer, subject and validity period.

## Lab 2: inspect a TLS connection

```bash
openssl s_client -connect example.com:443 -servername example.com
```

Record the negotiated TLS version and cipher suite. The output may not expose every detail needed for a full cryptographic assessment. Use additional client diagnostics and server-side configuration evidence where authorised.

## Lab 3: inspect a certificate chain

```bash
openssl s_client -connect example.com:443 -servername example.com -showcerts
```

Save and inspect certificates individually. Do not assume the leaf certificate alone represents the entire trust chain.

## Lab 4: inventory local OpenSSL capabilities

```bash
openssl version -a
openssl list -kem-algorithms
openssl list -signature-algorithms
```

Availability depends on the OpenSSL build and loaded providers. An algorithm appearing in a local list does not mean it is standardised, enabled, secure for a given use, or supported by a remote peer.

## Lab safety

- Use a lab endpoint or an explicitly authorised target.
- Do not change production crypto settings as part of discovery.
- Do not expose private keys or secrets in logs, screenshots or Git.
- Record tool version, command, timestamp and target.
- Confirm findings against server configuration and vendor documentation.
