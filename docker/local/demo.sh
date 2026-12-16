#!/bin/bash
set -euo pipefail
cd "$(dirname "$0")/../.."
source docker/local/settings.sh
docker compose exec -T ml python - < docker/local/demo.py
docker compose run --rm --no-deps -e SCHEDULER_RUN_ONCE=true scheduler
docker compose exec -T ml python - <<'PY'
import urllib.request as u,json,time
for i in range(20):
    with u.urlopen('http://inbox:8025/api/v1/messages') as r:
        if any('Dhaka Demo' in m['Subject'] for m in json.load(r)['messages']):
            print('Demo email delivered to Mailpit')
            break
    time.sleep(1)
else: raise SystemExit('No demo message found')
PY
