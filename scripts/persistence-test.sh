#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."
base_url="${BASE_URL:-http://localhost:3000}"
compose=(docker compose "$@")
email="persistence-$(date +%s)-$$@example.com"
password=$(openssl rand -hex 16)
credentials=$(jq -n --arg email "$email" --arg password "$password" '{email: $email, password: $password}')
registration=$(jq '. + {name: "Persistence Test"}' <<<"$credentials")

curl -fsS -H 'Content-Type: application/json' -d "$registration" \
  "$base_url/api/auth/register" >/dev/null
token=$(curl -fsS -H 'Content-Type: application/json' -d "$credentials" \
  "$base_url/api/auth/login" | jq -er '.token')
task_id=$(curl -fsS -H "Authorization: Bearer $token" -H 'Content-Type: application/json' \
  -d '{"title":"Persistence verification task","description":"Must survive PostgreSQL recreation"}' \
  "$base_url/api/tasks" | jq -er '.task.id')

# Query PostgreSQL directly so a Redis cache hit cannot pass the test.
show_task() {
  "${compose[@]}" exec -T postgres sh -ec \
    'exec psql -X -At -v ON_ERROR_STOP=1 -U "$POSTGRES_USER" -d "$POSTGRES_DB" -v task_id="$1"' \
    sh "$task_id" <<'SQL'
SELECT id || ' | ' || title FROM tasks WHERE id = :'task_id';
SQL
}

before=$(show_task)
[[ -n "$before" ]]
old_container=$("${compose[@]}" ps -q postgres)
printf 'Before recreation (%s)\n%s\n' "$old_container" "$before"
"${compose[@]}" stop postgres
"${compose[@]}" rm -f postgres
"${compose[@]}" up -d --wait --wait-timeout 120 postgres
new_container=$("${compose[@]}" ps -q postgres)
after=$(show_task)
printf 'After recreation (%s)\n%s\n' "$new_container" "$after"
[[ -n "$new_container" && "$old_container" != "$new_container" && "$before" == "$after" ]]
curl -fsS --retry 15 --retry-delay 2 --retry-all-errors "$base_url/health"
printf '\nPASS: PostgreSQL retained the task in a new container.\n'
