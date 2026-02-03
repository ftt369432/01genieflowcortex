---
summary: "Context window + compaction: how OpenClaw keeps sessions under model limits"
read_when:
  - You want to understand auto-compaction and /compact
  - You are debugging long sessions hitting context limits
<<<<<<< HEAD
---
=======
title: "Compaction"
---

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
# Context Window & Compaction

Every model has a **context window** (max tokens it can see). Long-running chats accumulate messages and tool results; once the window is tight, OpenClaw **compacts** older history to stay within limits.

## What compaction is
<<<<<<< HEAD
Compaction **summarizes older conversation** into a compact summary entry and keeps recent messages intact. The summary is stored in the session history, so future requests use:
=======

Compaction **summarizes older conversation** into a compact summary entry and keeps recent messages intact. The summary is stored in the session history, so future requests use:

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- The compaction summary
- Recent messages after the compaction point

Compaction **persists** in the session’s JSONL history.

## Configuration
<<<<<<< HEAD
See [Compaction config & modes](/concepts/compaction) for the `agents.defaults.compaction` settings.

## Auto-compaction (default on)
When a session nears or exceeds the model’s context window, OpenClaw triggers auto-compaction and may retry the original request using the compacted context.

You’ll see:
=======

See [Compaction config & modes](/concepts/compaction) for the `agents.defaults.compaction` settings.

## Auto-compaction (default on)

When a session nears or exceeds the model’s context window, OpenClaw triggers auto-compaction and may retry the original request using the compacted context.

You’ll see:

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- `🧹 Auto-compaction complete` in verbose mode
- `/status` showing `🧹 Compactions: <count>`

Before compaction, OpenClaw can run a **silent memory flush** turn to store
durable notes to disk. See [Memory](/concepts/memory) for details and config.

## Manual compaction
<<<<<<< HEAD
Use `/compact` (optionally with instructions) to force a compaction pass:
=======

Use `/compact` (optionally with instructions) to force a compaction pass:

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```
/compact Focus on decisions and open questions
```

## Context window source
<<<<<<< HEAD
Context window is model-specific. OpenClaw uses the model definition from the configured provider catalog to determine limits.

## Compaction vs pruning
=======

Context window is model-specific. OpenClaw uses the model definition from the configured provider catalog to determine limits.

## Compaction vs pruning

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- **Compaction**: summarises and **persists** in JSONL.
- **Session pruning**: trims old **tool results** only, **in-memory**, per request.

See [/concepts/session-pruning](/concepts/session-pruning) for pruning details.

## Tips
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Use `/compact` when sessions feel stale or context is bloated.
- Large tool outputs are already truncated; pruning can further reduce tool-result buildup.
- If you need a fresh slate, `/new` or `/reset` starts a new session id.
