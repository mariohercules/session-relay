#!/usr/bin/env bash
# Launches a headless pipeline worker in the background.
# Usage: bash scripts/spawn-worker.sh <stage> "<context for this run>"
set -euo pipefail

STAGE="${1:?usage: spawn-worker.sh <stage> \"<context>\"}"
shift
CONTEXT="${*:-}"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TEMPLATE="$ROOT/pilot/stages/$STAGE.md"

if [ ! -f "$TEMPLATE" ]; then
  echo "unknown stage: $STAGE (expected a template in pilot/stages/)" >&2
  exit 1
fi

cd "$ROOT"
mkdir -p work logs

PROMPT="$(cat "$TEMPLATE")

## Context for this run

$CONTEXT"

# No Bash in the allowlist: a -p session cannot answer permission prompts.
# stdin from /dev/null so the detached worker never blocks on the terminal.
nohup claude -p "$PROMPT" \
  --name "$STAGE" \
  --allowedTools "Read,Write,Edit,Glob,Grep,ListAgents,SendMessage" \
  < /dev/null >> "logs/$STAGE.log" 2>&1 &

echo "worker '$STAGE' started (pid $!) — log at logs/$STAGE.log"
