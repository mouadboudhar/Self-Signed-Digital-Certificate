#!/bin/bash

set -e
DOMAIN=${1:-localhost}
DAYS=${2:-365}
BITS=${3:-2048}
OUT_DIR="./certs"

mkdir -p "$OUT_DIR"

echo -e "[1/3] Generating RSA ${BITS}-bit private key..."
openssl genrsa -out "${OUT_DIR}/${DOMAIN}.key" "$BITS"

echo -e "[2/3] Generating self-signed certificate..."
openssl req -x509 \
  -new -key "${OUT_DIR}/${DOMAIN}.key" \
  -out "${OUT_DIR}/${DOMAIN}.crt" \
  -days "$DAYS" \
  -nodes \
  -subj "/C=US/ST=State/L=City/O=MyOrg/CN=${DOMAIN}" \
  -addext "subjectAltName=DNS:${DOMAIN},IP:127.0.0.1"

echo -e "[3/3] Verifying certificate..."
openssl x509 -in "${OUT_DIR}/${DOMAIN}.crt" -noout -text | \
  grep -E "(Subject:|Not Before:|Not After :|Public-Key:|Subject Alternative Name|DNS:|IP Address)"
echo ""

echo -e "Certificate generated successfully!"
echo -e "  Key  → ${OUT_DIR}/${DOMAIN}.key"
echo -e "  Cert → ${OUT_DIR}/${DOMAIN}.crt"
