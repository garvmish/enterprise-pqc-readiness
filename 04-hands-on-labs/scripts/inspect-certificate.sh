#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Usage: $0 <certificate.pem>" >&2
  exit 2
fi

cert="$1"
if [[ ! -r "$cert" ]]; then
  echo "Cannot read certificate: $cert" >&2
  exit 1
fi

echo "== OpenSSL version =="
openssl version
echo
echo "== Certificate details =="
openssl x509 -in "$cert" -noout \
  -subject -issuer -serial -dates \
  -ext subjectAltName \
  -text | grep -E 'Subject:|Issuer:|Serial Number:|Not Before:|Not After :|Public Key Algorithm:|Public-Key:|ASN1 OID:|Signature Algorithm:|DNS:|IP Address:' || true
echo
echo "Note: This is a basic inspection aid, not a complete certificate or PQC assessment."
