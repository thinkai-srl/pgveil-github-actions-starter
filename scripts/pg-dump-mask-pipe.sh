#!/usr/bin/env bash
# On-the-fly streaming PostgreSQL dump anonymization (zero unmasked files written to disk)
# Usage:
#   SOURCE_DATABASE_URL="postgres://..." TARGET_DATABASE_URL="postgres://..." \
#   PGVEIL_HMAC_SECRET="32-char-secret" ./scripts/pg-dump-mask-pipe.sh
set -euo pipefail

: "${SOURCE_DATABASE_URL:?Set SOURCE_DATABASE_URL (read-only replica recommended)}"
: "${TARGET_DATABASE_URL:?Set TARGET_DATABASE_URL (staging or local dev database)}"
: "${PGVEIL_HMAC_SECRET:?Set PGVEIL_HMAC_SECRET}"

POLICY_PATH="${POLICY_PATH:-./masking.yaml}"

echo "[pgveil] Validating ${POLICY_PATH}..."
pgveil lint --policy "${POLICY_PATH}"

echo "[pgveil] Streaming pg_dump -> pgveil mask-dump -> psql (0 unmasked bytes on disk)..."
pg_dump --no-owner --no-acl "${SOURCE_DATABASE_URL}" \
  | pgveil mask-dump --policy "${POLICY_PATH}" --dialect postgres \
  | psql -v ON_ERROR_STOP=1 "${TARGET_DATABASE_URL}"

echo "[pgveil] Done: target database seeded with deterministically masked data."
