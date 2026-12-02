# Claude Code

@AGENTS.md

## Claude Code Settings

- NEVER edit files under `~/.claude/` directly.
- Always edit the source files under `config/claude/` in this repository instead.
  - `config/agents/instructions.md` + `config/claude/instructions.md` → concatenated into `~/.claude/CLAUDE.md`
  - `config/claude/settings.json` → merged into `~/.claude/settings.json`
  - `config/claude/keybindings.json` → synced to `~/.claude/keybindings.json`
  - `config/claude/scripts/*` → synced to `~/.claude/scripts/`
  - `config/claude/mcp-servers.json` → registered as user-scope MCP servers in `~/.claude.json`
  - `config/claude/agents/*.md` → synced to `~/.claude/agents/` (reusable subagents / Agent Teams teammates)
- User-level skills and plugins are managed on the claude.ai account and synced by Claude Code, not by this repository.
