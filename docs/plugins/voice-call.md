---
summary: "Voice Call plugin: outbound + inbound calls via Twilio/Telnyx/Plivo (plugin install + config + CLI)"
read_when:
  - You want to place an outbound voice call from OpenClaw
  - You are configuring or developing the voice-call plugin
<<<<<<< HEAD
=======
title: "Voice Call Plugin"
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
---

# Voice Call (plugin)

Voice calls for OpenClaw via a plugin. Supports outbound notifications and
multi-turn conversations with inbound policies.

Current providers:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- `twilio` (Programmable Voice + Media Streams)
- `telnyx` (Call Control v2)
- `plivo` (Voice API + XML transfer + GetInput speech)
- `mock` (dev/no network)

Quick mental model:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Install plugin
- Restart Gateway
- Configure under `plugins.entries.voice-call.config`
- Use `openclaw voicecall ...` or the `voice_call` tool

## Where it runs (local vs remote)

The Voice Call plugin runs **inside the Gateway process**.

If you use a remote Gateway, install/configure the plugin on the **machine running the Gateway**, then restart the Gateway to load it.

## Install

### Option A: install from npm (recommended)

```bash
openclaw plugins install @openclaw/voice-call
```

Restart the Gateway afterwards.

### Option B: install from a local folder (dev, no copying)

```bash
openclaw plugins install ./extensions/voice-call
cd ./extensions/voice-call && pnpm install
```

Restart the Gateway afterwards.

## Config

Set config under `plugins.entries.voice-call.config`:

```json5
{
  plugins: {
    entries: {
      "voice-call": {
        enabled: true,
        config: {
          provider: "twilio", // or "telnyx" | "plivo" | "mock"
          fromNumber: "+15550001234",
          toNumber: "+15550005678",

          twilio: {
            accountSid: "ACxxxxxxxx",
<<<<<<< HEAD
            authToken: "..."
=======
            authToken: "...",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
          },

          plivo: {
            authId: "MAxxxxxxxxxxxxxxxxxxxx",
<<<<<<< HEAD
            authToken: "..."
=======
            authToken: "...",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
          },

          // Webhook server
          serve: {
            port: 3334,
<<<<<<< HEAD
            path: "/voice/webhook"
=======
            path: "/voice/webhook",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
          },

          // Public exposure (pick one)
          // publicUrl: "https://example.ngrok.app/voice/webhook",
          // tunnel: { provider: "ngrok" },
          // tailscale: { mode: "funnel", path: "/voice/webhook" }

          outbound: {
<<<<<<< HEAD
            defaultMode: "notify" // notify | conversation
=======
            defaultMode: "notify", // notify | conversation
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
          },

          streaming: {
            enabled: true,
<<<<<<< HEAD
            streamPath: "/voice/stream"
          }
        }
      }
    }
  }
=======
            streamPath: "/voice/stream",
          },
        },
      },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

Notes:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- Twilio/Telnyx require a **publicly reachable** webhook URL.
- Plivo requires a **publicly reachable** webhook URL.
- `mock` is a local dev provider (no network calls).
- `skipSignatureVerification` is for local testing only.
- If you use ngrok free tier, set `publicUrl` to the exact ngrok URL; signature verification is always enforced.
- `tunnel.allowNgrokFreeTierLoopbackBypass: true` allows Twilio webhooks with invalid signatures **only** when `tunnel.provider="ngrok"` and `serve.bind` is loopback (ngrok local agent). Use for local dev only.
- Ngrok free tier URLs can change or add interstitial behavior; if `publicUrl` drifts, Twilio signatures will fail. For production, prefer a stable domain or Tailscale funnel.

## TTS for calls

Voice Call uses the core `messages.tts` configuration (OpenAI or ElevenLabs) for
streaming speech on calls. You can override it under the plugin config with the
**same shape** — it deep‑merges with `messages.tts`.

```json5
{
  tts: {
    provider: "elevenlabs",
    elevenlabs: {
      voiceId: "pMsXgVXv3BLzUgSXRplE",
<<<<<<< HEAD
      modelId: "eleven_multilingual_v2"
    }
  }
=======
      modelId: "eleven_multilingual_v2",
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

Notes:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- **Edge TTS is ignored for voice calls** (telephony audio needs PCM; Edge output is unreliable).
- Core TTS is used when Twilio media streaming is enabled; otherwise calls fall back to provider native voices.

### More examples

Use core TTS only (no override):

```json5
{
  messages: {
    tts: {
      provider: "openai",
<<<<<<< HEAD
      openai: { voice: "alloy" }
    }
  }
=======
      openai: { voice: "alloy" },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

Override to ElevenLabs just for calls (keep core default elsewhere):

```json5
{
  plugins: {
    entries: {
      "voice-call": {
        config: {
          tts: {
            provider: "elevenlabs",
            elevenlabs: {
              apiKey: "elevenlabs_key",
              voiceId: "pMsXgVXv3BLzUgSXRplE",
<<<<<<< HEAD
              modelId: "eleven_multilingual_v2"
            }
          }
        }
      }
    }
  }
=======
              modelId: "eleven_multilingual_v2",
            },
          },
        },
      },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

Override only the OpenAI model for calls (deep‑merge example):

```json5
{
  plugins: {
    entries: {
      "voice-call": {
        config: {
          tts: {
            openai: {
              model: "gpt-4o-mini-tts",
<<<<<<< HEAD
              voice: "marin"
            }
          }
        }
      }
    }
  }
=======
              voice: "marin",
            },
          },
        },
      },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Inbound calls

Inbound policy defaults to `disabled`. To enable inbound calls, set:

```json5
{
  inboundPolicy: "allowlist",
  allowFrom: ["+15550001234"],
<<<<<<< HEAD
  inboundGreeting: "Hello! How can I help?"
=======
  inboundGreeting: "Hello! How can I help?",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

Auto-responses use the agent system. Tune with:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- `responseModel`
- `responseSystemPrompt`
- `responseTimeoutMs`

## CLI

```bash
openclaw voicecall call --to "+15555550123" --message "Hello from OpenClaw"
openclaw voicecall continue --call-id <id> --message "Any questions?"
openclaw voicecall speak --call-id <id> --message "One moment"
openclaw voicecall end --call-id <id>
openclaw voicecall status --call-id <id>
openclaw voicecall tail
openclaw voicecall expose --mode funnel
```

## Agent tool

Tool name: `voice_call`

Actions:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
- `initiate_call` (message, to?, mode?)
- `continue_call` (callId, message)
- `speak_to_user` (callId, message)
- `end_call` (callId)
- `get_status` (callId)

This repo ships a matching skill doc at `skills/voice-call/SKILL.md`.

## Gateway RPC

- `voicecall.initiate` (`to?`, `message`, `mode?`)
- `voicecall.continue` (`callId`, `message`)
- `voicecall.speak` (`callId`, `message`)
- `voicecall.end` (`callId`)
- `voicecall.status` (`callId`)
