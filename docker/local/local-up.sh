#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."
source docker/local/settings.sh
docker compose up -d --wait postgres redis rabbitmq
db() { docker compose exec -T postgres sh -c 'exec psql -U "$POSTGRES_USER" -d "$POSTGRES_DB" "$@"' sh -v ON_ERROR_STOP=1 "$@"; }
db -c 'CREATE TABLE IF NOT EXISTS schema_migrations(version TEXT PRIMARY KEY, applied_at TIMESTAMPTZ NOT NULL DEFAULT NOW());'
for f in migrations/*.up.sql; do
 version=$(basename "$f")
 [[ "$version" =~ ^[0-9]+_[A-Za-z0-9_]+\.up\.sql$ ]] || exit 1
 if [[ $(db -tA -c "SELECT 1 FROM schema_migrations WHERE version='$version'") != 1 ]]; then
  { cat "$f"; echo; echo "INSERT INTO schema_migrations(version) VALUES ('$version');"; } | db --single-transaction -f -
 fi
done
docker compose build api ml
docker compose up -d --wait api ml forecast inbox worker scheduler
