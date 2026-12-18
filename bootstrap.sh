#!/bin/sh
# bootstrap.sh — subscribe an OPNsense box to the hongkongkiwi-selfhosted community
# package repository. Run as root on the firewall.
#
#   curl -fsSL https://github.com/hongkongkiwi-selfhosted/opnsense-packages/releases/latest/download/bootstrap.sh -o /tmp/bootstrap.sh
#   sh /tmp/bootstrap.sh
#
# Idempotent: safe to re-run. Removes cleanly by deleting the two files below.
set -eu

REPO_NAME="hongkongkiwi"
ABI="$(pkg config ABI 2>/dev/null || true)"
case "$ABI" in
  FreeBSD:15:*) CATALOG_TAG="pkg-catalog-15" ;;
  FreeBSD:14:*|"") CATALOG_TAG="pkg-catalog" ;;
  *) echo "ERROR: unsupported pkg ABI '${ABI}' (expected FreeBSD:14:amd64 or FreeBSD:15:amd64)" >&2; exit 1 ;;
esac
REPO_URL="https://github.com/hongkongkiwi-selfhosted/opnsense-packages/releases/download/${CATALOG_TAG}"
REPO_CONF="/usr/local/etc/pkg/repos/${REPO_NAME}.conf"
KEY_DIR="/usr/local/etc/pkg/keys"
KEY_FILE="${KEY_DIR}/hongkongkiwi.pub"

[ "$(id -u)" = "0" ] || { echo "ERROR: run as root (ssh root@<opnsense>)" >&2; exit 1; }

mkdir -p "$(dirname "$REPO_CONF")" "$KEY_DIR"

cat > "$REPO_CONF" <<EOF
# hongkongkiwi-selfhosted community package repository (installed by bootstrap.sh).
# Remove this file to unsubscribe.
${REPO_NAME}: {
    url: "${REPO_URL}",
    enabled: yes,
    signature_type: "PUBKEY",
    pubkey: "${KEY_FILE}"
}
EOF

fetch -o "$KEY_FILE" "${REPO_URL}/hongkongkiwi-public.pem" || {
  echo "ERROR: could not fetch the repository public key from ${REPO_URL}" >&2
  exit 1
}
chmod 0644 "$REPO_CONF" "$KEY_FILE"

echo ">> Refreshing package catalogs..."
pkg update

echo
echo ">> Available hongkongkiwi-selfhosted plugins:"
pkg search -g --repository "${REPO_NAME}" 'os-*' || true

cat <<'EOT'

Done. Open Firmware -> Plugins in the OPNsense web UI to install plugins, or run:
    pkg install os-<plugin>

To unsubscribe:
    rm /usr/local/etc/pkg/repos/hongkongkiwi.conf
    rm /usr/local/etc/pkg/keys/hongkongkiwi.pub
EOT
