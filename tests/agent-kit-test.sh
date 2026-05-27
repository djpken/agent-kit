#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
AGENT_KIT="$ROOT_DIR/bin/agent-kit"

fail() {
  echo "FAIL: $*" >&2
  exit 1
}

assert_file_contains() {
  local file="$1" needle="$2"
  grep -Fq "$needle" "$file" || fail "Expected $file to contain: $needle"
}

assert_count() {
  local expected="$1" needle="$2" file="$3"
  local actual
  actual="$(grep -F "$needle" "$file" | wc -l | xargs)"
  [[ "$actual" == "$expected" ]] || fail "Expected $needle count $expected in $file, got $actual"
}

tmpdir="$(mktemp -d)"
trap 'rm -rf "$tmpdir"' EXIT

template="$tmpdir/TEMPLATE_AGENTS.md"
cat > "$template" <<'TEMPLATE'
# Shared Agent Rules

- Keep changes focused.
TEMPLATE

project_without_agents="$tmpdir/no-agents"
mkdir -p "$project_without_agents"
git -C "$project_without_agents" init --quiet

(
  cd "$project_without_agents"
  "$AGENT_KIT" instructions install --template-file "$template" --template-id shared-rules
)

cmp -s "$template" "$project_without_agents/AGENTS.md" || fail "new project should receive a direct template copy"

project_with_agents="$tmpdir/with-agents"
mkdir -p "$project_with_agents"
git -C "$project_with_agents" init --quiet
cat > "$project_with_agents/AGENTS.md" <<'EXISTING'
# Existing Rules

- Keep the local project convention.
EXISTING

(
  cd "$project_with_agents"
  "$AGENT_KIT" instructions install --template-file "$template" --template-id shared-rules
  "$AGENT_KIT" instructions install --template-file "$template" --template-id shared-rules
)

assert_file_contains "$project_with_agents/AGENTS.md" "# Existing Rules"
assert_file_contains "$project_with_agents/AGENTS.md" "<!-- BEGIN agent-kit:shared-rules -->"
assert_file_contains "$project_with_agents/AGENTS.md" "# Shared Agent Rules"
assert_file_contains "$project_with_agents/AGENTS.md" "<!-- END agent-kit:shared-rules -->"
assert_count 1 "<!-- BEGIN agent-kit:shared-rules -->" "$project_with_agents/AGENTS.md"

echo "agent-kit tests passed"
