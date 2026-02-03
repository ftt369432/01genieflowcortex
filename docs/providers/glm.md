---
summary: "GLM model family overview + how to use it in OpenClaw"
read_when:
  - You want GLM models in OpenClaw
  - You need the model naming convention and setup
<<<<<<< HEAD
---
=======
title: "GLM Models"
---

>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
# GLM models

GLM is a **model family** (not a company) available through the Z.AI platform. In OpenClaw, GLM
models are accessed via the `zai` provider and model IDs like `zai/glm-4.7`.

## CLI setup

```bash
openclaw onboard --auth-choice zai-api-key
```

## Config snippet

```json5
{
  env: { ZAI_API_KEY: "sk-..." },
<<<<<<< HEAD
  agents: { defaults: { model: { primary: "zai/glm-4.7" } } }
=======
  agents: { defaults: { model: { primary: "zai/glm-4.7" } } },
>>>>>>> d5593d647c2f1aed1fef6f938f4d6ae95a503af3
}
```

## Notes

- GLM versions and availability can change; check Z.AI's docs for the latest.
- Example model IDs include `glm-4.7` and `glm-4.6`.
- For provider details, see [/providers/zai](/providers/zai).
