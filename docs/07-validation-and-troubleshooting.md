# 07. Validation And Troubleshooting

## Service Health Checks

Wenyu max proxy:

```powershell
Invoke-RestMethod http://127.0.0.1:15733/health
```

ScholarGraph:

```powershell
Invoke-RestMethod http://127.0.0.1:8766/health
```

Local supervisor:

```powershell
Invoke-RestMethod http://127.0.0.1:8765/health
```

MATLAB bridge or dashboard:

```powershell
Invoke-RestMethod http://127.0.0.1:8765/health
```

Adjust ports if local supervisor and MATLAB dashboard are separate in your implementation.

## Model Overlay Validation

```powershell
node --check "<WORKSPACE_ROOT>\tools\deploy-wenyu-codex55-apex-safe.mjs"
node --check "<WORKSPACE_ROOT>\tools\wenyu-max-proxy.mjs"
```

Check custom model:

```powershell
node -e "const fs=require('fs'); const j=JSON.parse(fs.readFileSync(process.env.USERPROFILE+'/.codex/custom-models.json','utf8')); const m=j.models.find(x=>x.slug==='wenyu-codex-5.5-apex'); console.log({exists:!!m, figure:m?.base_instructions?.includes('Apex Mechanism Figure Library')});"
```

## Full Stack Check

```powershell
& "<WORKSPACE_ROOT>\Wenyu-ZedG\Start-WenyuZedG-FullStack.ps1" -NoWenyu
```

Expected:

```text
ScholarGraph ready
Codex compat proxy listening or explicitly skipped
Wenyu max proxy ready
MATLAB Runtime Dashboard ready or explicitly skipped
startup complete
```

## Common Issues

### Local supervisor degraded

Symptoms:

```json
{
  "status": "degraded",
  "model_available": false
}
```

Actions:

1. Check Ollama or local model server.
2. Pull or build the expected model.
3. Restart supervisor.
4. Continue fail-open but lower claims until review works.

### Codex compat proxy health returns 404

Some proxies do not implement `/health`.

Actions:

1. Check whether the port is listening.
2. Send a known compatible test request if supported.
3. Do not treat 404 as fatal unless the agent cannot connect.

### MATLAB unavailable

Actions:

1. Check MATLAB executable path.
2. Check license and batch-mode startup.
3. Use CLI fallback if Engine API fails.
4. Report `unavailable` state instead of pretending runtime access exists.

### Large matrix explodes context

Fix:

- reduce preview size
- return shape and statistics
- add optional diagnostics only when requested
- never send full large matrices to cloud model

### Figure looks good but evidence is weak

Fix:

- lower manuscript claim
- add baseline/control/uncertainty
- add finite-size/convergence
- mark `[NEEDS RUN]` or `[NEEDS VERIFICATION]`

## Workstation Snapshot From Source Installation

Observed health on the source workstation:

```text
ScholarGraph: ok
Wenyu max proxy: ok
local Qwen supervisor endpoint: reachable but degraded
Codex compat proxy /health: 404, likely no health endpoint
MATLAB dashboard: reachable through full-stack check
```

Do not copy this as your own result. Rerun checks locally.

