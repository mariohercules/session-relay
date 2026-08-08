#!/usr/bin/env bash
# Opens the interactive orchestrator session, named "pilot".
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

if [ ! -f .claude/settings.json ]; then
  echo "Warning: .claude/settings.json doesn't exist yet."
  echo "Activate the pipeline configuration with:"
  echo "  cp .claude/settings.example.json .claude/settings.json"
  echo "Without it, worker messages may be held pending your approval."
  echo
fi

mkdir -p work logs

exec claude --name pilot \
  "Read pilot/orchestrator.md and follow that playbook as the pipeline orchestrator. Introduce yourself in two sentences and wait for the task."
