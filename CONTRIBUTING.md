# Contributing to session-relay

Thanks for your interest! This project is a reference implementation of a linear
pipeline of Claude Code sessions coordinated through cross-session messaging.
Keep changes small and aligned with that purpose.

## Development standards

### Commits

[Conventional Commits](https://www.conventionalcommits.org/), in English,
imperative mood:

```
feat(pipeline): add docs stage between dev and qa
fix(spawn): quote stage name to survive paths with spaces
docs(readme): clarify why QA review is static by default
```

Allowed types: `feat`, `fix`, `docs`, `refactor`, `chore`, `ci`. Subject line up
to 72 characters; add a body explaining the *why* when the change isn't trivial.

### Shell scripts

- Follow the [Google Shell Style Guide](https://google.github.io/styleguide/shellguide.html)
- Must pass [ShellCheck](https://www.shellcheck.net/) with zero warnings
  (CI enforces this)
- `#!/usr/bin/env bash` and `set -euo pipefail` in every script
- Quote every expansion; `UPPER_CASE` for constants, `lower_case` for locals

### Comments

English only. Every script starts with a one-line purpose and a `Usage:` line.
In the body, comment only non-obvious decisions — the *why*, never the *what*.

## Before opening a PR

```sh
bash -n scripts/*.sh        # syntax
shellcheck scripts/*.sh     # lint (same check CI runs)
```

If your change touches the pipeline flow, run it end to end on macOS or Linux
(see the README) and mention the result in the PR description.
