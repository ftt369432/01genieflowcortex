---
summary: "Schema-accurate configuration examples for common OpenClaw setups"
read_when:
  - Learning how to configure OpenClaw
  - Looking for configuration examples
  - Setting up OpenClaw for the first time
<<<<<<< HEAD
---
=======
title: "Configuration Examples"
---

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
# Configuration Examples

Examples below are aligned with the current config schema. For the exhaustive reference and per-field notes, see [Configuration](/gateway/configuration).

## Quick start

### Absolute minimum
<<<<<<< HEAD
```json5
{
  agent: { workspace: "~/.openclaw/workspace" },
  channels: { whatsapp: { allowFrom: ["+15555550123"] } }
=======

```json5
{
  agent: { workspace: "~/.openclaw/workspace" },
  channels: { whatsapp: { allowFrom: ["+15555550123"] } },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

Save to `~/.openclaw/openclaw.json` and you can DM the bot from that number.

### Recommended starter
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  identity: {
    name: "Clawd",
    theme: "helpful assistant",
<<<<<<< HEAD
    emoji: "🦞"
  },
  agent: {
    workspace: "~/.openclaw/workspace",
    model: { primary: "anthropic/claude-sonnet-4-5" }
=======
    emoji: "🦞",
  },
  agent: {
    workspace: "~/.openclaw/workspace",
    model: { primary: "anthropic/claude-sonnet-4-5" },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },
  channels: {
    whatsapp: {
      allowFrom: ["+15555550123"],
<<<<<<< HEAD
      groups: { "*": { requireMention: true } }
    }
  }
=======
      groups: { "*": { requireMention: true } },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Expanded example (major options)

> JSON5 lets you use comments and trailing commas. Regular JSON works too.

```json5
{
  // Environment + shell
  env: {
    OPENROUTER_API_KEY: "sk-or-...",
    vars: {
<<<<<<< HEAD
      GROQ_API_KEY: "gsk-..."
    },
    shellEnv: {
      enabled: true,
      timeoutMs: 15000
    }
=======
      GROQ_API_KEY: "gsk-...",
    },
    shellEnv: {
      enabled: true,
      timeoutMs: 15000,
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Auth profile metadata (secrets live in auth-profiles.json)
  auth: {
    profiles: {
      "anthropic:me@example.com": { provider: "anthropic", mode: "oauth", email: "me@example.com" },
      "anthropic:work": { provider: "anthropic", mode: "api_key" },
      "openai:default": { provider: "openai", mode: "api_key" },
<<<<<<< HEAD
      "openai-codex:default": { provider: "openai-codex", mode: "oauth" }
=======
      "openai-codex:default": { provider: "openai-codex", mode: "oauth" },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },
    order: {
      anthropic: ["anthropic:me@example.com", "anthropic:work"],
      openai: ["openai:default"],
<<<<<<< HEAD
      "openai-codex": ["openai-codex:default"]
    }
=======
      "openai-codex": ["openai-codex:default"],
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Identity
  identity: {
    name: "Samantha",
    theme: "helpful sloth",
<<<<<<< HEAD
    emoji: "🦥"
=======
    emoji: "🦥",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Logging
  logging: {
    level: "info",
    file: "/tmp/openclaw/openclaw.log",
    consoleLevel: "info",
    consoleStyle: "pretty",
<<<<<<< HEAD
    redactSensitive: "tools"
=======
    redactSensitive: "tools",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Message formatting
  messages: {
    messagePrefix: "[openclaw]",
    responsePrefix: ">",
    ackReaction: "👀",
<<<<<<< HEAD
    ackReactionScope: "group-mentions"
=======
    ackReactionScope: "group-mentions",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Routing + queue
  routing: {
    groupChat: {
      mentionPatterns: ["@openclaw", "openclaw"],
<<<<<<< HEAD
      historyLimit: 50
=======
      historyLimit: 50,
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },
    queue: {
      mode: "collect",
      debounceMs: 1000,
      cap: 20,
      drop: "summarize",
      byChannel: {
        whatsapp: "collect",
        telegram: "collect",
        discord: "collect",
        slack: "collect",
        signal: "collect",
        imessage: "collect",
<<<<<<< HEAD
        webchat: "collect"
      }
    }
=======
        webchat: "collect",
      },
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Tooling
  tools: {
    media: {
      audio: {
        enabled: true,
        maxBytes: 20971520,
        models: [
          { provider: "openai", model: "gpt-4o-mini-transcribe" },
          // Optional CLI fallback (Whisper binary):
          // { type: "cli", command: "whisper", args: ["--model", "base", "{{MediaPath}}"] }
        ],
<<<<<<< HEAD
        timeoutSeconds: 120
=======
        timeoutSeconds: 120,
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
      },
      video: {
        enabled: true,
        maxBytes: 52428800,
<<<<<<< HEAD
        models: [{ provider: "google", model: "gemini-3-flash-preview" }]
      }
    }
=======
        models: [{ provider: "google", model: "gemini-3-flash-preview" }],
      },
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Session behavior
  session: {
    scope: "per-sender",
    reset: {
      mode: "daily",
      atHour: 4,
<<<<<<< HEAD
      idleMinutes: 60
    },
    resetByChannel: {
      discord: { mode: "idle", idleMinutes: 10080 }
=======
      idleMinutes: 60,
    },
    resetByChannel: {
      discord: { mode: "idle", idleMinutes: 10080 },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },
    resetTriggers: ["/new", "/reset"],
    store: "~/.openclaw/agents/default/sessions/sessions.json",
    typingIntervalSeconds: 5,
    sendPolicy: {
      default: "allow",
<<<<<<< HEAD
      rules: [
        { action: "deny", match: { channel: "discord", chatType: "group" } }
      ]
    }
=======
      rules: [{ action: "deny", match: { channel: "discord", chatType: "group" } }],
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Channels
  channels: {
    whatsapp: {
      dmPolicy: "pairing",
      allowFrom: ["+15555550123"],
      groupPolicy: "allowlist",
      groupAllowFrom: ["+15555550123"],
<<<<<<< HEAD
      groups: { "*": { requireMention: true } }
=======
      groups: { "*": { requireMention: true } },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },

    telegram: {
      enabled: true,
      botToken: "YOUR_TELEGRAM_BOT_TOKEN",
      allowFrom: ["123456789"],
      groupPolicy: "allowlist",
      groupAllowFrom: ["123456789"],
<<<<<<< HEAD
      groups: { "*": { requireMention: true } }
=======
      groups: { "*": { requireMention: true } },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },

    discord: {
      enabled: true,
      token: "YOUR_DISCORD_BOT_TOKEN",
      dm: { enabled: true, allowFrom: ["steipete"] },
      guilds: {
        "123456789012345678": {
          slug: "friends-of-openclaw",
          requireMention: false,
          channels: {
            general: { allow: true },
<<<<<<< HEAD
            help: { allow: true, requireMention: true }
          }
        }
      }
=======
            help: { allow: true, requireMention: true },
          },
        },
      },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },

    slack: {
      enabled: true,
      botToken: "xoxb-REPLACE_ME",
      appToken: "xapp-REPLACE_ME",
      channels: {
<<<<<<< HEAD
        "#general": { allow: true, requireMention: true }
=======
        "#general": { allow: true, requireMention: true },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
      },
      dm: { enabled: true, allowFrom: ["U123"] },
      slashCommand: {
        enabled: true,
        name: "openclaw",
        sessionPrefix: "slack:slash",
<<<<<<< HEAD
        ephemeral: true
      }
    }
=======
        ephemeral: true,
      },
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Agent runtime
  agents: {
    defaults: {
      workspace: "~/.openclaw/workspace",
      userTimezone: "America/Chicago",
      model: {
        primary: "anthropic/claude-sonnet-4-5",
<<<<<<< HEAD
        fallbacks: ["anthropic/claude-opus-4-5", "openai/gpt-5.2"]
      },
      imageModel: {
        primary: "openrouter/anthropic/claude-sonnet-4-5"
=======
        fallbacks: ["anthropic/claude-opus-4-5", "openai/gpt-5.2"],
      },
      imageModel: {
        primary: "openrouter/anthropic/claude-sonnet-4-5",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
      },
      models: {
        "anthropic/claude-opus-4-5": { alias: "opus" },
        "anthropic/claude-sonnet-4-5": { alias: "sonnet" },
<<<<<<< HEAD
        "openai/gpt-5.2": { alias: "gpt" }
=======
        "openai/gpt-5.2": { alias: "gpt" },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
      },
      thinkingDefault: "low",
      verboseDefault: "off",
      elevatedDefault: "on",
      blockStreamingDefault: "off",
      blockStreamingBreak: "text_end",
      blockStreamingChunk: {
        minChars: 800,
        maxChars: 1200,
<<<<<<< HEAD
        breakPreference: "paragraph"
      },
      blockStreamingCoalesce: {
        idleMs: 1000
      },
      humanDelay: {
        mode: "natural"
=======
        breakPreference: "paragraph",
      },
      blockStreamingCoalesce: {
        idleMs: 1000,
      },
      humanDelay: {
        mode: "natural",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
      },
      timeoutSeconds: 600,
      mediaMaxMb: 5,
      typingIntervalSeconds: 5,
      maxConcurrent: 3,
      heartbeat: {
        every: "30m",
        model: "anthropic/claude-sonnet-4-5",
        target: "last",
        to: "+15555550123",
        prompt: "HEARTBEAT",
<<<<<<< HEAD
        ackMaxChars: 300
=======
        ackMaxChars: 300,
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
      },
      memorySearch: {
        provider: "gemini",
        model: "gemini-embedding-001",
        remote: {
<<<<<<< HEAD
          apiKey: "${GEMINI_API_KEY}"
        },
        extraPaths: ["../team-docs", "/srv/shared-notes"]
=======
          apiKey: "${GEMINI_API_KEY}",
        },
        extraPaths: ["../team-docs", "/srv/shared-notes"],
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
      },
      sandbox: {
        mode: "non-main",
        perSession: true,
        workspaceRoot: "~/.openclaw/sandboxes",
        docker: {
          image: "openclaw-sandbox:bookworm-slim",
          workdir: "/workspace",
          readOnlyRoot: true,
          tmpfs: ["/tmp", "/var/tmp", "/run"],
          network: "none",
<<<<<<< HEAD
          user: "1000:1000"
        },
        browser: {
          enabled: false
        }
      }
    }
=======
          user: "1000:1000",
        },
        browser: {
          enabled: false,
        },
      },
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  tools: {
    allow: ["exec", "process", "read", "write", "edit", "apply_patch"],
    deny: ["browser", "canvas"],
    exec: {
      backgroundMs: 10000,
      timeoutSec: 1800,
<<<<<<< HEAD
      cleanupMs: 1800000
=======
      cleanupMs: 1800000,
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },
    elevated: {
      enabled: true,
      allowFrom: {
        whatsapp: ["+15555550123"],
        telegram: ["123456789"],
        discord: ["steipete"],
        slack: ["U123"],
        signal: ["+15555550123"],
        imessage: ["user@example.com"],
<<<<<<< HEAD
        webchat: ["session:demo"]
      }
    }
=======
        webchat: ["session:demo"],
      },
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Custom model providers
  models: {
    mode: "merge",
    providers: {
      "custom-proxy": {
        baseUrl: "http://localhost:4000/v1",
        apiKey: "LITELLM_KEY",
        api: "openai-responses",
        authHeader: true,
        headers: { "X-Proxy-Region": "us-west" },
        models: [
          {
            id: "llama-3.1-8b",
            name: "Llama 3.1 8B",
            api: "openai-responses",
            reasoning: false,
            input: ["text"],
            cost: { input: 0, output: 0, cacheRead: 0, cacheWrite: 0 },
            contextWindow: 128000,
<<<<<<< HEAD
            maxTokens: 32000
          }
        ]
      }
    }
=======
            maxTokens: 32000,
          },
        ],
      },
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Cron jobs
  cron: {
    enabled: true,
    store: "~/.openclaw/cron/cron.json",
<<<<<<< HEAD
    maxConcurrentRuns: 2
=======
    maxConcurrentRuns: 2,
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Webhooks
  hooks: {
    enabled: true,
    path: "/hooks",
    token: "shared-secret",
    presets: ["gmail"],
    transformsDir: "~/.openclaw/hooks",
    mappings: [
      {
        id: "gmail-hook",
        match: { path: "gmail" },
        action: "agent",
        wakeMode: "now",
        name: "Gmail",
        sessionKey: "hook:gmail:{{messages[0].id}}",
        messageTemplate: "From: {{messages[0].from}}\nSubject: {{messages[0].subject}}",
        textTemplate: "{{messages[0].snippet}}",
        deliver: true,
        channel: "last",
        to: "+15555550123",
        thinking: "low",
        timeoutSeconds: 300,
<<<<<<< HEAD
        transform: { module: "./transforms/gmail.js", export: "transformGmail" }
      }
=======
        transform: { module: "./transforms/gmail.js", export: "transformGmail" },
      },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    ],
    gmail: {
      account: "openclaw@gmail.com",
      label: "INBOX",
      topic: "projects/<project-id>/topics/gog-gmail-watch",
      subscription: "gog-gmail-watch-push",
      pushToken: "shared-push-token",
      hookUrl: "http://127.0.0.1:18789/hooks/gmail",
      includeBody: true,
      maxBytes: 20000,
      renewEveryMinutes: 720,
      serve: { bind: "127.0.0.1", port: 8788, path: "/" },
<<<<<<< HEAD
      tailscale: { mode: "funnel", path: "/gmail-pubsub" }
    }
=======
      tailscale: { mode: "funnel", path: "/gmail-pubsub" },
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  // Gateway + networking
  gateway: {
    mode: "local",
    port: 18789,
    bind: "loopback",
    controlUi: { enabled: true, basePath: "/openclaw" },
    auth: {
      mode: "token",
      token: "gateway-token",
<<<<<<< HEAD
      allowTailscale: true
    },
    tailscale: { mode: "serve", resetOnExit: false },
    remote: { url: "ws://gateway.tailnet:18789", token: "remote-token" },
    reload: { mode: "hybrid", debounceMs: 300 }
=======
      allowTailscale: true,
    },
    tailscale: { mode: "serve", resetOnExit: false },
    remote: { url: "ws://gateway.tailnet:18789", token: "remote-token" },
    reload: { mode: "hybrid", debounceMs: 300 },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },

  skills: {
    allowBundled: ["gemini", "peekaboo"],
    load: {
<<<<<<< HEAD
      extraDirs: ["~/Projects/agent-scripts/skills"]
    },
    install: {
      preferBrew: true,
      nodeManager: "npm"
=======
      extraDirs: ["~/Projects/agent-scripts/skills"],
    },
    install: {
      preferBrew: true,
      nodeManager: "npm",
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },
    entries: {
      "nano-banana-pro": {
        enabled: true,
        apiKey: "GEMINI_KEY_HERE",
<<<<<<< HEAD
        env: { GEMINI_API_KEY: "GEMINI_KEY_HERE" }
      },
      peekaboo: { enabled: true }
    }
  }
=======
        env: { GEMINI_API_KEY: "GEMINI_KEY_HERE" },
      },
      peekaboo: { enabled: true },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Common patterns

### Multi-platform setup
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  agent: { workspace: "~/.openclaw/workspace" },
  channels: {
    whatsapp: { allowFrom: ["+15555550123"] },
    telegram: {
      enabled: true,
      botToken: "YOUR_TOKEN",
<<<<<<< HEAD
      allowFrom: ["123456789"]
=======
      allowFrom: ["123456789"],
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
    },
    discord: {
      enabled: true,
      token: "YOUR_TOKEN",
<<<<<<< HEAD
      dm: { allowFrom: ["yourname"] }
    }
  }
=======
      dm: { allowFrom: ["yourname"] },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

### OAuth with API key failover
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  auth: {
    profiles: {
      "anthropic:subscription": {
        provider: "anthropic",
        mode: "oauth",
<<<<<<< HEAD
        email: "me@example.com"
      },
      "anthropic:api": {
        provider: "anthropic",
        mode: "api_key"
      }
    },
    order: {
      anthropic: ["anthropic:subscription", "anthropic:api"]
    }
=======
        email: "me@example.com",
      },
      "anthropic:api": {
        provider: "anthropic",
        mode: "api_key",
      },
    },
    order: {
      anthropic: ["anthropic:subscription", "anthropic:api"],
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },
  agent: {
    workspace: "~/.openclaw/workspace",
    model: {
      primary: "anthropic/claude-sonnet-4-5",
<<<<<<< HEAD
      fallbacks: ["anthropic/claude-opus-4-5"]
    }
  }
=======
      fallbacks: ["anthropic/claude-opus-4-5"],
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

### Anthropic subscription + API key, MiniMax fallback
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  auth: {
    profiles: {
      "anthropic:subscription": {
        provider: "anthropic",
        mode: "oauth",
<<<<<<< HEAD
        email: "user@example.com"
      },
      "anthropic:api": {
        provider: "anthropic",
        mode: "api_key"
      }
    },
    order: {
      anthropic: ["anthropic:subscription", "anthropic:api"]
    }
=======
        email: "user@example.com",
      },
      "anthropic:api": {
        provider: "anthropic",
        mode: "api_key",
      },
    },
    order: {
      anthropic: ["anthropic:subscription", "anthropic:api"],
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },
  models: {
    providers: {
      minimax: {
        baseUrl: "https://api.minimax.io/anthropic",
        api: "anthropic-messages",
<<<<<<< HEAD
        apiKey: "${MINIMAX_API_KEY}"
      }
    }
=======
        apiKey: "${MINIMAX_API_KEY}",
      },
    },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },
  agent: {
    workspace: "~/.openclaw/workspace",
    model: {
      primary: "anthropic/claude-opus-4-5",
<<<<<<< HEAD
      fallbacks: ["minimax/MiniMax-M2.1"]
    }
  }
=======
      fallbacks: ["minimax/MiniMax-M2.1"],
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

### Work bot (restricted access)
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  identity: {
    name: "WorkBot",
<<<<<<< HEAD
    theme: "professional assistant"
  },
  agent: {
    workspace: "~/work-openclaw",
    elevated: { enabled: false }
=======
    theme: "professional assistant",
  },
  agent: {
    workspace: "~/work-openclaw",
    elevated: { enabled: false },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },
  channels: {
    slack: {
      enabled: true,
      botToken: "xoxb-...",
      channels: {
        "#engineering": { allow: true, requireMention: true },
<<<<<<< HEAD
        "#general": { allow: true, requireMention: true }
      }
    }
  }
=======
        "#general": { allow: true, requireMention: true },
      },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

### Local models only
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  agent: {
    workspace: "~/.openclaw/workspace",
<<<<<<< HEAD
    model: { primary: "lmstudio/minimax-m2.1-gs32" }
=======
    model: { primary: "lmstudio/minimax-m2.1-gs32" },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
  },
  models: {
    mode: "merge",
    providers: {
      lmstudio: {
        baseUrl: "http://127.0.0.1:1234/v1",
        apiKey: "lmstudio",
        api: "openai-responses",
        models: [
          {
            id: "minimax-m2.1-gs32",
            name: "MiniMax M2.1 GS32",
            reasoning: false,
            input: ["text"],
            cost: { input: 0, output: 0, cacheRead: 0, cacheWrite: 0 },
            contextWindow: 196608,
<<<<<<< HEAD
            maxTokens: 8192
          }
        ]
      }
    }
  }
=======
            maxTokens: 8192,
          },
        ],
      },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Tips

- If you set `dmPolicy: "open"`, the matching `allowFrom` list must include `"*"`.
- Provider IDs differ (phone numbers, user IDs, channel IDs). Use the provider docs to confirm the format.
- Optional sections to add later: `web`, `browser`, `ui`, `discovery`, `canvasHost`, `talk`, `signal`, `imessage`.
- See [Providers](/channels/whatsapp) and [Troubleshooting](/gateway/troubleshooting) for deeper setup notes.
