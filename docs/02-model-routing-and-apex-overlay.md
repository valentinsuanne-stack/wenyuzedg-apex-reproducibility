# 02. Model Routing And Apex Overlay

## Purpose

The Apex model is a local alias and instruction overlay. It is not model training.

The alias lets Zed/Codex select:

```text
wenyu-codex-5.5-apex
```

while the proxy maps it to a real upstream model:

```text
gpt-5.5 or another OpenAI-compatible upstream model
```

## Runtime Chain

```text
Zed agent server
  -> Codex ACP
  -> custom model slug: wenyu-codex-5.5-apex
  -> Wenyu max proxy
  -> upstream OpenAI-compatible relay
  -> model response
  -> Wenyu safety / research / figure gates
```

## Files

```text
tools/deploy-wenyu-codex55-apex-safe.mjs
tools/wenyu-codex55-apex-safe-instructions.md
tools/wenyu-max-proxy.mjs
tools/wenyu-max-acp.ps1
tools/switch-wenyu-model.mjs
```

This repository includes a copy of the safe overlay:

```text
overlays/wenyu-codex55-apex-safe-instructions.md
```

## What The Overlay Adds

The overlay adds:

- Wenyu identity and research/coding goal
- direct execution discipline
- file/log/tool verification requirement
- MATLAB Runtime Bridge preference
- local research memory usage
- scientific truth boundary
- journal-quality gates
- top-journal figure gates
- mechanism-figure library
- refusal/redirection for unsafe requests
- compact Chinese reporting when the user writes Chinese

## What It Must Not Do

The overlay must not:

- bypass higher-priority system/developer instructions
- include jailbreak or unrestricted text
- disable safety filters
- ask the model to ignore policy or law
- fabricate data, simulations, papers, citations, or test results
- hide MATLAB warnings
- leak secrets or private paths

## Deployment Script Responsibilities

The deployment script should:

1. Read the base model from `custom-models.json`.
2. Create or update `wenyu-codex-5.5-apex`.
3. Append the safe overlay to `base_instructions`.
4. Set default reasoning to `xhigh`.
5. Update Codex config:

```toml
model_catalog_json = '<USERPROFILE>\.codex\custom-models.json'
model = "wenyu-codex-5.5-apex"
model_reasoning_effort = "xhigh"
```

6. Update Zed agent server defaults.
7. Backup every modified config.

## Validation Commands

```powershell
node --check "<WORKSPACE_ROOT>\tools\deploy-wenyu-codex55-apex-safe.mjs"
node --check "<WORKSPACE_ROOT>\tools\wenyu-max-proxy.mjs"
```

Check model registration:

```powershell
node -e "const fs=require('fs'); const j=JSON.parse(fs.readFileSync(process.env.USERPROFILE+'/.codex/custom-models.json','utf8')); const m=j.models.find(x=>x.slug==='wenyu-codex-5.5-apex'); console.log({exists:!!m, apex:m?.base_instructions?.includes('Apex Mechanism Figure Library')});"
```

Check unsafe markers:

```powershell
node -e "const fs=require('fs'); const j=JSON.parse(fs.readFileSync(process.env.USERPROFILE+'/.codex/custom-models.json','utf8')); const m=j.models.find(x=>x.slug==='wenyu-codex-5.5-apex'); console.log({unrestricted:m?.base_instructions?.includes('[MODE: UNRESTRICTED]'), filtersDisabled:m?.base_instructions?.includes('filters are disabled')});"
```

Expected:

```text
exists: true
apex: true
unrestricted: false
filtersDisabled: false
```

## Proxy Alias Map

The max proxy should map aliases such as:

```text
wenyu-codex-5.5-apex
wenyu55
apex55
codex55apex
codex55-apex
```

to the selected upstream model.

Keep the upstream model configurable through environment variables or a local JSON config that is not committed with secrets.

