---
summary: "RPC adapters for external CLIs (signal-cli, imsg) and gateway patterns"
read_when:
  - Adding or changing external CLI integrations
  - Debugging RPC adapters (signal-cli, imsg)
<<<<<<< HEAD
---
=======
title: "RPC Adapters"
---

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
# RPC adapters

OpenClaw integrates external CLIs via JSON-RPC. Two patterns are used today.

## Pattern A: HTTP daemon (signal-cli)
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- `signal-cli` runs as a daemon with JSON-RPC over HTTP.
- Event stream is SSE (`/api/v1/events`).
- Health probe: `/api/v1/check`.
- OpenClaw owns lifecycle when `channels.signal.autoStart=true`.

See [Signal](/channels/signal) for setup and endpoints.

## Pattern B: stdio child process (imsg)
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- OpenClaw spawns `imsg rpc` as a child process.
- JSON-RPC is line-delimited over stdin/stdout (one JSON object per line).
- No TCP port, no daemon required.

Core methods used:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- `watch.subscribe` → notifications (`method: "message"`)
- `watch.unsubscribe`
- `send`
- `chats.list` (probe/diagnostics)

See [iMessage](/channels/imessage) for setup and addressing (`chat_id` preferred).

## Adapter guidelines
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Gateway owns the process (start/stop tied to provider lifecycle).
- Keep RPC clients resilient: timeouts, restart on exit.
- Prefer stable IDs (e.g., `chat_id`) over display strings.
