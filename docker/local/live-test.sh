#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."
source docker/local/settings.sh live
docker compose run --rm --no-deps -T seed < docker/local/live.py
docker compose run --rm --no-deps -e SCHEDULER_RUN_ONCE=true scheduler
