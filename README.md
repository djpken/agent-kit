# Agent Kit

`agent-kit` manages project-level AI agent skills, Claude plugins, and `AGENTS.md` instruction templates for Claude Code, Codex, and Cursor.

## Install

```bash
./install.sh
```

This copies `bin/agent-kit` to `~/.local/bin/agent-kit`.

## Usage

```bash
agent-kit
agent-kit skills list --agent codex
agent-kit skills install --agent claude
agent-kit instructions list
agent-kit instructions install --template agent-kit-guidelines
agent-kit instructions install --template-file /path/to/AGENTS.md --template-id shared-rules
```

The CLI uses the current Git repository as the project scope. If you run it outside a Git repository, it falls back to `~/Projects/agent-kit` unless `AGENT_KIT_DIR` is set.

## Environment

- `AGENT_KIT_DIR`: path to this repository, default `~/Projects/agent-kit`.

## Test

```bash
./tests/agent-kit-test.sh
```
