#!/usr/bin/env bash
set -euo pipefail

required=(
  "frontend/Dockerfile"
  "backend/Dockerfile"
  "docker-compose.yml"
  "docker-compose.deploy.yml"
)

missing=0
for file in "${required[@]}"; do
  if [[ -f "$file" ]]; then
    echo "PASS: $file"
  else
    echo "FAIL: missing $file"
    missing=1
  fi
done

if [[ "$missing" -ne 0 ]]; then
  exit 1
fi

echo "All required submission files are present."
