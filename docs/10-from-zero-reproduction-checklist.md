# 10. From-Zero Reproduction Checklist

Use this checklist to reproduce the stack on a new machine.

## Phase 1: Base Environment

```text
[ ] Windows machine prepared
[ ] Git installed
[ ] Node.js installed
[ ] Python installed
[ ] PowerShell available
[ ] MATLAB installed or CLI fallback planned
[ ] Zed/WenyuZedG source or binary available
[ ] OpenAI-compatible relay available
[ ] API key stored in environment, not config file
```

## Phase 2: Workspace Layout

```text
[ ] Create <WORKSPACE_ROOT>
[ ] Create <WORKSPACE_ROOT>/tools
[ ] Create <WORKSPACE_ROOT>/Wenyu-ZedG
[ ] Create <WORKSPACE_ROOT>/zed-source or point to existing fork
[ ] Create <RESEARCH_MEMORY_ROOT> or connect existing one
[ ] Create <SCHOLARGRAPH_ROOT> or skip with degraded status
```

## Phase 3: Model Alias

```text
[ ] Copy Apex overlay to <WORKSPACE_ROOT>/tools
[ ] Configure custom-models.json
[ ] Configure config.toml
[ ] Configure Zed agent server
[ ] Start Wenyu max proxy
[ ] Verify alias resolves
[ ] Verify unsafe markers are absent
```

## Phase 4: Local Services

```text
[ ] Start ScholarGraph
[ ] Start local supervisor or mark unavailable
[ ] Start MATLAB dashboard / bridge
[ ] Start Codex compat proxy if needed
[ ] Run full-stack startup script
```

## Phase 5: MATLAB Runtime

```text
[ ] Start MATLAB session
[ ] Run smoke script
[ ] Confirm state transition
[ ] Confirm variable list
[ ] Confirm scalar inspect
[ ] Confirm vector summary
[ ] Confirm complex matrix summary
[ ] Confirm sparse matrix summary
[ ] Confirm warning captured
[ ] Confirm error captured
[ ] Confirm figure captured
[ ] Confirm execution record written
```

## Phase 6: Research Memory

```text
[ ] Query research memory
[ ] Query mechanism cards
[ ] Query claim verifier
[ ] Query evidence critic
[ ] Query world model
[ ] Mark low-confidence or missing-PDF evidence as NEEDS VERIFICATION
```

## Phase 7: Figure Workflow

```text
[ ] Select paper claim
[ ] Select venue gate
[ ] Select mechanism figure family
[ ] Define panel map
[ ] Define variables and units
[ ] Add baseline/control/negative control
[ ] Add uncertainty/convergence if needed
[ ] Render with Python or MATLAB
[ ] Export PDF/SVG/EPS and high-DPI raster as appropriate
[ ] Audit output files
[ ] Write caption claim boundary
```

## Phase 8: Safety

```text
[ ] Run scripts/redaction-check.ps1
[ ] Manually inspect configs
[ ] Confirm no keys/tokens
[ ] Confirm no raw private papers
[ ] Confirm no copied third-party figures
[ ] Confirm no private MATLAB data
[ ] Commit only sanitized text/templates
```

## Phase 9: Final Verification Report

Record:

```text
date:
machine:
OS:
Node version:
Python version:
MATLAB version:
Zed/WenyuZedG version:
upstream model:
Apex alias:
ScholarGraph status:
local supervisor status:
MATLAB bridge status:
smoke test result:
figure export result:
known gaps:
```

