# session-relay — pipeline of sessions via cross-session messaging

Prototype: an orchestrator session (`pilot`) drives headless workers through a
linear pipeline `spec → dev → qa`, using cross-session messages to advance stages.

## Repository map

- `pilot/orchestrator.md` — playbook for the orchestrator session (loaded at start)
- `pilot/stages/*.md` — prompt template for each worker
- `scripts/start-pilot.sh` — opens the interactive `pilot` session
- `scripts/spawn-worker.sh <stage> "<context>"` — launches a background `claude -p` worker
- `scripts/check-setup.sh` — validates machine requirements
- `work/` — artifacts produced by the pipeline (spec, code, QA report, state)
- `logs/` — stdout/stderr of each worker

## Conventions

- Cross-session messages follow the format `[<stage>] DONE — <summary>` or
  `[<stage>] FAILED — <reason>`. Summaries cite the paths of produced files.
- Artifacts travel through files in `work/`; messages carry text only.
- Workers don't have `Bash` in their allowlist (headless sessions can't answer
  permission prompts); QA is a static review by default.

## Development standards

- **Commits**: [Conventional Commits](https://www.conventionalcommits.org/)
  (`feat`, `fix`, `docs`, `refactor`, `chore`, `ci`), written in English,
  imperative mood, subject ≤ 72 chars, body explains the why when non-trivial.
  The repository owner is the sole author — never add `Co-Authored-By` or any
  AI-generation trailer.
- **Shell**: [Google Shell Style Guide](https://google.github.io/styleguide/shellguide.html),
  ShellCheck-clean. `#!/usr/bin/env bash`, `set -euo pipefail` (drop `-e` only
  with a stated reason), every expansion quoted, `UPPER_CASE` constants and
  `lower_case` locals, `local` inside functions, scripts past ~50 lines split
  into verb-named functions.
- **Comments**: English only. Every script opens with a one-line purpose and a
  `Usage:` line. In the body, comment only non-obvious whys — never narrate what
  a line plainly does.
- **CI**: ShellCheck runs on every push and pull request
  (`.github/workflows/ci.yml`). Keep it green.
