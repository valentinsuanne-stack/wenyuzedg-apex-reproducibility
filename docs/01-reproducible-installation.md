# 01. Reproducible Installation

This document describes a reproducible Windows-first installation. Linux/macOS can reuse the architecture, but paths and process startup scripts must be adapted.

## Required Software

Install:

- Git
- Node.js 20 or newer
- Python 3.10 or newer
- PowerShell 7 recommended
- GitHub CLI if you want to publish your fork
- Zed source tree or a WenyuZedG-compatible Zed fork
- MATLAB if MATLAB runtime features are required
- Ollama or another local-model server if local Qwen review is required

Optional:

- Docker Desktop, only if your ScholarGraph or local services use containers
- Rust toolchain, if rebuilding the Zed/Wenyu binary

## Suggested Directory Layout

Use your own paths, but keep the same logical layout:

```text
<WORKSPACE_ROOT>/
  Wenyu-ZedG/
    Start-WenyuZedG-FullStack.ps1
    wenyu-full-stack.config.json
    logs/
    .wenyu/runtime/
  zed-source/
    tools/matlab-runtime-bridge/
  tools/
    wenyu-max-proxy.mjs
    wenyu-max-acp.ps1
    deploy-wenyu-codex55-apex-safe.mjs
    wenyu-codex55-apex-safe-instructions.md
    wenyu_top_journal_plotting/
  github_exports/
```

Separate research memory:

```text
<RESEARCH_MEMORY_ROOT>/
  scripts/
  cards/
  cards_deep/
  innovation/
  research_world_model/
  mechanism_cards/
  mechanism_extreme_v2/
  mechanism_evidence_chain_v3/
  evidence_critic/
  simulation_templates/
  reports/
```

## Environment Variables

Recommended:

```powershell
$env:WENYU_WORKSPACE_ROOT = "<WORKSPACE_ROOT>"
$env:WENYU_RESEARCH_MEMORY_ROOT = "<RESEARCH_MEMORY_ROOT>"
$env:WENYU_SCHOLARGRAPH_ROOT = "<SCHOLARGRAPH_ROOT>"
$env:WENYU_MAX_PROXY_TARGET_BASE = "<OPENAI_COMPATIBLE_BASE_URL>"
$env:OPENAI_API_KEY = "<YOUR_API_KEY>"
$env:CODEX_API_KEY = "<YOUR_API_KEY>"
```

Never commit real values.

## Install Steps

1. Clone or prepare your WenyuZedG-compatible Zed fork.

2. Place the tool scripts under:

```text
<WORKSPACE_ROOT>/tools/
```

3. Create the Codex custom model catalog:

```text
%USERPROFILE%\.codex\custom-models.json
```

4. Install the Apex overlay using the deployment script described in:

```text
docs/02-model-routing-and-apex-overlay.md
```

5. Configure Zed agent servers with:

```text
configs/zed.settings.agent-server.example.json
```

6. Configure full-stack startup with:

```text
configs/wenyu-full-stack.config.example.json
```

7. Start services:

```powershell
& "<WORKSPACE_ROOT>\Wenyu-ZedG\Start-WenyuZedG-FullStack.ps1"
```

8. Validate:

```powershell
Invoke-RestMethod http://127.0.0.1:15733/health
Invoke-RestMethod http://127.0.0.1:8766/health
Invoke-RestMethod http://127.0.0.1:8765/health
```

If a service is unavailable, report degraded status instead of pretending it works.

## Rebuild Zed/Wenyu Binary

Only required if you changed Rust/GPUI source.

The exact build command depends on the fork. Typical Zed-style builds use Cargo from the source root. Do not publish a build command as verified unless it actually ran in your environment.

Record:

```text
source commit:
rustc version:
cargo command:
target profile:
output binary:
test command:
```

## Minimal Smoke Test

After installation:

1. Open WenyuZedG.
2. Select `wenyu-codex-5.5-apex`.
3. Ask the agent for current runtime status.
4. Check max proxy health.
5. Check local supervisor health.
6. Check ScholarGraph health.
7. If MATLAB is installed, run a tiny script:

```matlab
a = 1 + 1;
v = 1:5;
z = [1+2i, 3-4i];
warning('wenyu:smoke', 'smoke warning');
```

8. Confirm variables are summarized rather than fully dumped.

