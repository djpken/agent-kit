# Repository Guidelines

## Project Structure & Module Organization

This repository contains `agent-kit`, a shell-based manager for project-level AI agent skills, plugins, and `AGENTS.md` instruction templates.

- `bin/agent-kit`: main executable.
- `tests/`: shell smoke tests for CLI behavior.
- `README.md`: user-facing installation and usage notes.

Keep the executable self-contained unless a dependency meaningfully reduces shell complexity.

## Build, Test, and Development Commands

- `./tests/agent-kit-test.sh`: run the current CLI regression test.
- `./install.sh`: install `bin/agent-kit` to `~/.local/bin/agent-kit`.
- `bin/agent-kit skills list --agent codex`: check registry parsing without interactive selection.
- `bin/agent-kit instructions list`: list available instruction templates.

Run commands from the repository root unless a script says otherwise.

## Coding Style & Naming Conventions

Shell scripts use Bash with `set -euo pipefail`, uppercase constants, and lowercase helper functions. Keep registry rows aligned enough to scan, but prefer clear behavior over decorative formatting. JSON written by scripts should remain pretty-printed and machine-editable.

## Testing Guidelines

Add focused shell tests for behavior that mutates project files, especially idempotency and path selection. For interactive flows, keep non-interactive flags available so tests can exercise the same code paths.

## Commit & Pull Request Guidelines

Use short imperative commit messages, preferably with a conventional prefix such as `fix:`, `feat:`, or `chore:`. Pull requests should describe user-visible CLI behavior, mention any path or install changes, and list the validation commands run.

## Security & Configuration Tips

Do not commit tokens, personal access credentials, or machine-local permission files. Be careful with hooks and install scripts because they are copied into user-level tool paths.
