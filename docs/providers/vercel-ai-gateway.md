---
title: "Vercel AI Gateway"
summary: "Vercel AI Gateway setup (auth + model selection)"
read_when:
  - You want to use Vercel AI Gateway with OpenClaw
  - You need the API key env var or CLI auth choice
---
<<<<<<< HEAD
# Vercel AI Gateway


The [Vercel AI Gateway](https://vercel.com/ai-gateway) provides a unified API to access hundreds of models through a single endpoint. 
=======

# Vercel AI Gateway

The [Vercel AI Gateway](https://vercel.com/ai-gateway) provides a unified API to access hundreds of models through a single endpoint.
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3

- Provider: `vercel-ai-gateway`
- Auth: `AI_GATEWAY_API_KEY`
- API: Anthropic Messages compatible

## Quick start

<<<<<<< HEAD
1) Set the API key (recommended: store it for the Gateway):
=======
1. Set the API key (recommended: store it for the Gateway):
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3

```bash
openclaw onboard --auth-choice ai-gateway-api-key
```

<<<<<<< HEAD
2) Set a default model:
=======
2. Set a default model:
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3

```json5
{
  agents: {
    defaults: {
<<<<<<< HEAD
      model: { primary: "vercel-ai-gateway/anthropic/claude-opus-4.5" }
    }
  }
=======
      model: { primary: "vercel-ai-gateway/anthropic/claude-opus-4.5" },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Non-interactive example

```bash
openclaw onboard --non-interactive \
  --mode local \
  --auth-choice ai-gateway-api-key \
  --ai-gateway-api-key "$AI_GATEWAY_API_KEY"
```

## Environment note

If the Gateway runs as a daemon (launchd/systemd), make sure `AI_GATEWAY_API_KEY`
is available to that process (for example, in `~/.openclaw/.env` or via
`env.shellEnv`).
