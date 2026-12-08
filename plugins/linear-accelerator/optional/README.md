# Optional: bundle the Linear MCP server

The plugin does **not** register a Linear MCP server by default. Most setups already
connect Linear (claude.ai connector, `claude mcp add`, Codex `config.toml`, Cursor
settings), and a second registration would duplicate every Linear tool.

If a machine has no Linear connection yet, either connect it the usual way for that
client, or copy one of these files to the plugin root and reinstall:

| Client                                      | File to copy             | Copy to     |
| ------------------------------------------- | ------------------------ | ----------- |
| Claude Code                                 | `claude-code.mcp.json`   | `.mcp.json` |
| Agent Plugins clients (Codex, Cursor, etc.) | `agent-plugins.mcp.json` | `mcp.json`  |

The server is Linear's hosted MCP (`https://mcp.linear.app/mcp`); it signs in with
OAuth on first use.
