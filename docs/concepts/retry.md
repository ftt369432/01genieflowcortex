---
summary: "Retry policy for outbound provider calls"
read_when:
  - Updating provider retry behavior or defaults
  - Debugging provider send errors or rate limits
<<<<<<< HEAD
---
# Retry policy

## Goals
=======
title: "Retry Policy"
---

# Retry policy

## Goals

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Retry per HTTP request, not per multi-step flow.
- Preserve ordering by retrying only the current step.
- Avoid duplicating non-idempotent operations.

## Defaults
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Attempts: 3
- Max delay cap: 30000 ms
- Jitter: 0.1 (10 percent)
- Provider defaults:
  - Telegram min delay: 400 ms
  - Discord min delay: 500 ms

## Behavior
<<<<<<< HEAD
### Discord
=======

### Discord

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Retries only on rate-limit errors (HTTP 429).
- Uses Discord `retry_after` when available, otherwise exponential backoff.

### Telegram
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Retries on transient errors (429, timeout, connect/reset/closed, temporarily unavailable).
- Uses `retry_after` when available, otherwise exponential backoff.
- Markdown parse errors are not retried; they fall back to plain text.

## Configuration
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
Set retry policy per provider in `~/.openclaw/openclaw.json`:

```json5
{
  channels: {
    telegram: {
      retry: {
        attempts: 3,
        minDelayMs: 400,
        maxDelayMs: 30000,
<<<<<<< HEAD
        jitter: 0.1
      }
=======
        jitter: 0.1,
      },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },
    discord: {
      retry: {
        attempts: 3,
        minDelayMs: 500,
        maxDelayMs: 30000,
<<<<<<< HEAD
        jitter: 0.1
      }
    }
  }
=======
        jitter: 0.1,
      },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Notes
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Retries apply per request (message send, media upload, reaction, poll, sticker).
- Composite flows do not retry completed steps.
