#!/usr/bin/env bash
# Checks the cross-session messaging requirements on this machine.
set -uo pipefail

MIN="2.1.224"
OK=1

case "$(uname -s)" in
  Darwin|Linux) echo "ok  OS: $(uname -s)" ;;
  *)
    echo "FAIL  OS $(uname -s): cross-session messaging requires macOS or Linux"
    OK=0
    ;;
esac

if command -v claude >/dev/null 2>&1; then
  VERSION="$(claude --version 2>/dev/null | grep -oE '[0-9]+\.[0-9]+\.[0-9]+' | head -1)"
  if [ -n "$VERSION" ] && [ "$(printf '%s\n%s\n' "$MIN" "$VERSION" | sort -V | head -1)" = "$MIN" ]; then
    echo "ok  Claude Code $VERSION (minimum $MIN)"
  else
    echo "FAIL  Claude Code ${VERSION:-unknown} — update to $MIN+ (claude update)"
    OK=0
  fi
else
  echo "FAIL  'claude' not found in PATH"
  OK=0
fi

for VAR in CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC DISABLE_TELEMETRY DO_NOT_TRACK DISABLE_GROWTHBOOK; do
  if [ -n "${!VAR:-}" ]; then
    echo "WARN  $VAR='${!VAR}' is set — it can turn off cross-session messaging (also check any 'env' map in your settings)"
  fi
done

if [ -f "$(dirname "$0")/../.claude/settings.json" ]; then
  echo "ok  .claude/settings.json present"
else
  echo "WARN  .claude/settings.json missing — activate with: cp .claude/settings.example.json .claude/settings.json"
fi

echo
if [ "$OK" = "1" ]; then
  echo "Requirements met. Final confirmation: open a session and type /list-agents — if the command is recognized, messaging is on."
else
  echo "There are failures above. Fix them before running the pipeline."
  exit 1
fi
