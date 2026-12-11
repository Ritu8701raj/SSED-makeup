#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
: "${DOCKERHUB_USERNAME:?Export your Docker Hub username}"
: "${POSTGRES_PASSWORD:?Export the PostgreSQL password}"
: "${JWT_SECRET:?Export the JWT signing secret}"
if [[ ! "$DOCKERHUB_USERNAME" =~ ^[a-z0-9][a-z0-9_-]*$ ]]; then
  echo "Invalid Docker Hub namespace" >&2
  exit 1
fi

# Keep credentials out of shell arguments, manifest files and apply annotations.
python3 - <<'PY' | kubectl apply --server-side -f -
import base64
import json
import os

print(json.dumps({
    "apiVersion": "v1",
    "kind": "Secret",
    "metadata": {"name": "taskflow-secrets"},
    "type": "Opaque",
    "data": {
        key: base64.b64encode(os.environ[key].encode()).decode()
        for key in ("POSTGRES_PASSWORD", "JWT_SECRET")
    },
}))
PY

kubectl create configmap taskflow-schema --from-file=10-taskflow.sql=backend/db/init.sql \
  --dry-run=client -o yaml | kubectl apply -f -

# Render the supplied namespace into the two published image references.
sed "s|image: dockerhub-user/|image: ${DOCKERHUB_USERNAME}/|" k8s/*.yaml | kubectl apply -f -
for deployment in postgres redis backend frontend; do
  kubectl rollout status "deployment/$deployment" --timeout=180s
done
