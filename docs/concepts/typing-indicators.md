---
summary: "When OpenClaw shows typing indicators and how to tune them"
read_when:
  - Changing typing indicator behavior or defaults
<<<<<<< HEAD
---
=======
title: "Typing Indicators"
---

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
# Typing indicators

Typing indicators are sent to the chat channel while a run is active. Use
`agents.defaults.typingMode` to control **when** typing starts and `typingIntervalSeconds`
to control **how often** it refreshes.

## Defaults
<<<<<<< HEAD
When `agents.defaults.typingMode` is **unset**, OpenClaw keeps the legacy behavior:
=======

When `agents.defaults.typingMode` is **unset**, OpenClaw keeps the legacy behavior:

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- **Direct chats**: typing starts immediately once the model loop begins.
- **Group chats with a mention**: typing starts immediately.
- **Group chats without a mention**: typing starts only when message text begins streaming.
- **Heartbeat runs**: typing is disabled.

## Modes
<<<<<<< HEAD
Set `agents.defaults.typingMode` to one of:
=======

Set `agents.defaults.typingMode` to one of:

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- `never` — no typing indicator, ever.
- `instant` — start typing **as soon as the model loop begins**, even if the run
  later returns only the silent reply token.
- `thinking` — start typing on the **first reasoning delta** (requires
  `reasoningLevel: "stream"` for the run).
- `message` — start typing on the **first non-silent text delta** (ignores
  the `NO_REPLY` silent token).

Order of “how early it fires”:
`never` → `message` → `thinking` → `instant`

## Configuration
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  agent: {
    typingMode: "thinking",
<<<<<<< HEAD
    typingIntervalSeconds: 6
  }
=======
    typingIntervalSeconds: 6,
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

You can override mode or cadence per session:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  session: {
    typingMode: "message",
<<<<<<< HEAD
    typingIntervalSeconds: 4
  }
=======
    typingIntervalSeconds: 4,
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Notes
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- `message` mode won’t show typing for silent-only replies (e.g. the `NO_REPLY`
  token used to suppress output).
- `thinking` only fires if the run streams reasoning (`reasoningLevel: "stream"`).
  If the model doesn’t emit reasoning deltas, typing won’t start.
- Heartbeats never show typing, regardless of mode.
- `typingIntervalSeconds` controls the **refresh cadence**, not the start time.
  The default is 6 seconds.
