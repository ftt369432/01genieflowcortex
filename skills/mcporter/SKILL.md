---
name: mcporter
description: Use the mcporter CLI to list, configure, auth, and call MCP servers/tools directly (HTTP or stdio), including ad-hoc servers, config edits, and CLI/type generation.
homepage: http://mcporter.dev
<<<<<<< HEAD
metadata: {"openclaw":{"emoji":"📦","requires":{"bins":["mcporter"]},"install":[{"id":"node","kind":"node","package":"mcporter","bins":["mcporter"],"label":"Install mcporter (node)"}]}}
=======
metadata:
  {
    "openclaw":
      {
        "emoji": "📦",
        "requires": { "bins": ["mcporter"] },
        "install":
          [
            {
              "id": "node",
              "kind": "node",
              "package": "mcporter",
              "bins": ["mcporter"],
              "label": "Install mcporter (node)",
            },
          ],
      },
  }
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
---

# mcporter

Use `mcporter` to work with MCP servers directly.

Quick start
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- `mcporter list`
- `mcporter list <server> --schema`
- `mcporter call <server.tool> key=value`

Call tools
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Selector: `mcporter call linear.list_issues team=ENG limit:5`
- Function syntax: `mcporter call "linear.create_issue(title: \"Bug\")"`
- Full URL: `mcporter call https://api.example.com/mcp.fetch url:https://example.com`
- Stdio: `mcporter call --stdio "bun run ./server.ts" scrape url=https://example.com`
- JSON payload: `mcporter call <server.tool> --args '{"limit":5}'`

Auth + config
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- OAuth: `mcporter auth <server | url> [--reset]`
- Config: `mcporter config list|get|add|remove|import|login|logout`

Daemon
<<<<<<< HEAD
- `mcporter daemon start|status|stop|restart`

Codegen
=======

- `mcporter daemon start|status|stop|restart`

Codegen

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- CLI: `mcporter generate-cli --server <name>` or `--command <url>`
- Inspect: `mcporter inspect-cli <path> [--json]`
- TS: `mcporter emit-ts <server> --mode client|types`

Notes
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Config default: `./config/mcporter.json` (override with `--config`).
- Prefer `--output json` for machine-readable results.
