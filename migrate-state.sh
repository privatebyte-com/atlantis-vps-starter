#!/usr/bin/env bash
# Safe Terraform state backup & verification helper before migrating off HCP Terraform
# to an independent S3 / PostgreSQL remote state backend.
set -euo pipefail

BACKUP_FILE="backup-$(date -u +%Y%m%dT%H%M%SZ).tfstate"

echo "1. Pulling current state into ${BACKUP_FILE} (mode 0600)..."
umask 077
terraform state pull > "${BACKUP_FILE}"

if [ ! -s "${BACKUP_FILE}" ]; then
  echo "ERROR: Pulled state file is empty. Aborting." >&2
  exit 1
fi

echo "2. Verifying JSON structure & SHA-256 checksum..."
python3 -m json.tool "${BACKUP_FILE}" >/dev/null
sha256sum "${BACKUP_FILE}" 2>/dev/null || shasum -a 256 "${BACKUP_FILE}"

echo ""
echo "Backup verified: ${BACKUP_FILE}"
echo "Next steps:"
echo "  1. Store ${BACKUP_FILE} in encrypted off-box storage (never commit .tfstate to Git)."
echo "  2. Update your backend {} block to your independent S3 / PostgreSQL backend."
echo "  3. Run: terraform init -migrate-state"
echo "  4. Run: terraform plan  (confirm 0 unintended resource replacements before decommissioning legacy workspace)"
