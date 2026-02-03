---
summary: "Deepgram transcription for inbound voice notes"
read_when:
  - You want Deepgram speech-to-text for audio attachments
  - You need a quick Deepgram config example
<<<<<<< HEAD
---
=======
title: "Deepgram"
---

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
# Deepgram (Audio Transcription)

Deepgram is a speech-to-text API. In OpenClaw it is used for **inbound audio/voice note
transcription** via `tools.media.audio`.

When enabled, OpenClaw uploads the audio file to Deepgram and injects the transcript
into the reply pipeline (`{{Transcript}}` + `[Audio]` block). This is **not streaming**;
it uses the pre-recorded transcription endpoint.

Website: https://deepgram.com  
Docs: https://developers.deepgram.com

## Quick start

<<<<<<< HEAD
1) Set your API key:
=======
1. Set your API key:

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```
DEEPGRAM_API_KEY=dg_...
```

<<<<<<< HEAD
2) Enable the provider:
=======
2. Enable the provider:

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  tools: {
    media: {
      audio: {
        enabled: true,
<<<<<<< HEAD
        models: [{ provider: "deepgram", model: "nova-3" }]
      }
    }
  }
=======
        models: [{ provider: "deepgram", model: "nova-3" }],
      },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Options

- `model`: Deepgram model id (default: `nova-3`)
- `language`: language hint (optional)
- `tools.media.audio.providerOptions.deepgram.detect_language`: enable language detection (optional)
- `tools.media.audio.providerOptions.deepgram.punctuate`: enable punctuation (optional)
- `tools.media.audio.providerOptions.deepgram.smart_format`: enable smart formatting (optional)

Example with language:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  tools: {
    media: {
      audio: {
        enabled: true,
<<<<<<< HEAD
        models: [
          { provider: "deepgram", model: "nova-3", language: "en" }
        ]
      }
    }
  }
=======
        models: [{ provider: "deepgram", model: "nova-3", language: "en" }],
      },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

Example with Deepgram options:
<<<<<<< HEAD
=======

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
```json5
{
  tools: {
    media: {
      audio: {
        enabled: true,
        providerOptions: {
          deepgram: {
            detect_language: true,
            punctuate: true,
<<<<<<< HEAD
            smart_format: true
          }
        },
        models: [{ provider: "deepgram", model: "nova-3" }]
      }
    }
  }
=======
            smart_format: true,
          },
        },
        models: [{ provider: "deepgram", model: "nova-3" }],
      },
    },
  },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Notes

- Authentication follows the standard provider auth order; `DEEPGRAM_API_KEY` is the simplest path.
- Override endpoints or headers with `tools.media.audio.baseUrl` and `tools.media.audio.headers` when using a proxy.
- Output follows the same audio rules as other providers (size caps, timeouts, transcript injection).
