#!/bin/sh
# bootstrap.sh — subscribe an OPNsense box to the hongkongkiwi-home community
# package repository. Run as root on the firewall.
#
#   curl -fsSL https://github.com/hongkongkiwi-home/opnsense-packages/releases/latest/download/bootstrap.sh -o /tmp/bootstrap.sh
#   sh /tmp/bootstrap.sh
#
# Idempotent: safe to re-run. Removes cleanly by deleting the two files below.
set -eu

REPO_NAME="hongkongkiwi"
REPO_URL="https://github.com/hongkongkiwi-home/opnsense-packages/releases/latest/download"
REPO_CONF="/usr/local/etc/pkg/repos/${REPO_NAME}.conf"
FP_DIR="/usr/local/etc/pkg/fingerprints/${REPO_NAME}/trusted"
FP_FILE="${FP_DIR}/hongkongkiwi-home"
FINGERPRINT="9a32fb8d2ce81a10553ca29acf979f209464f98833090d81223ab4ea565ce727"

[ "$(id -u)" = "0" ] || { echo "ERROR: run as root (ssh root@<opnsense>)" >&2; exit 1; }

mkdir -p "$(dirname "$REPO_CONF")" "$FP_DIR"

cat > "$REPO_CONF" <<EOF
# hongkongkiwi-home community package repository (installed by bootstrap.sh).
# Remove this file to unsubscribe.
${REPO_NAME}: {
    url: "${REPO_URL}",
    enabled: yes,
    signature_type: "FINGERPRINTS",
    fingerprints: "/usr/local/etc/pkg/fingerprints/${REPO_NAME}"
}
EOF

cat > "$FP_FILE" <<EOF
function: sha256
fingerprint: ${FINGERPRINT}
EOF

chmod 0644 "$REPO_CONF" "$FP_FILE"

echo ">> Refreshing package catalogs..."
pkg update

echo
echo ">> Available hongkongkiwi-home plugins:"
pkg search -g --repository "${REPO_NAME}" 'os-*' || true

cat <<'EOT'

Done. Open Firmware -> Plugins in the OPNsense web UI to install plugins, or run:
    pkg install os-<plugin>

To unsubscribe:
    rm /usr/local/etc/pkg/repos/hongkongkiwi.conf
    rm -r /usr/local/etc/pkg/fingerprints/hongkongkiwi
EOT
