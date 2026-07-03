# 09. Capability Matrix

This matrix separates implemented architecture, required external services, and validation status.

## Model And Agent Layer

| Capability | Reproduction Artifact | Required Service | Validation |
|---|---|---|---|
| Apex model alias | `overlays/wenyu-codex55-apex-safe-instructions.md` | OpenAI-compatible upstream relay | custom model exists |
| Wenyu max proxy | documented in `docs/02-model-routing-and-apex-overlay.md` | Node.js | `/health` returns ok |
| Codex ACP routing | `configs/zed.settings.agent-server.example.json` | Codex ACP executable | Zed agent starts |
| Act/Plan style workflow | overlay instruction contract | Zed/agent UI support | manual UI check |
| full-access mode | Zed agent config | Zed support | manual UI check |

## Local Review And Knowledge Layer

| Capability | Reproduction Artifact | Required Service | Validation |
|---|---|---|---|
| Local supervisor | `docs/03-local-supervisor-and-scholargraph.md` | Ollama/Qwen or compatible service | health endpoint |
| ScholarGraph | `docs/03-local-supervisor-and-scholargraph.md` | ScholarGraph API | `/health` returns ok |
| Research memory | directory contract in docs | local corpus | query scripts return evidence |
| Evidence critic | command contract | local scripts | query returns maturity/risks |
| Page-level verification | command contract | parsed PDFs/page index | query returns page candidates |
| Mechanism cards | command contract | mechanism card JSON | query returns mechanisms |
| Claim verifier | command contract | V2/V3 evidence | verdict and anchors |

## MATLAB Runtime Layer

| Capability | Reproduction Artifact | Required Service | Validation |
|---|---|---|---|
| start/attach session | `docs/04-matlab-runtime-bridge.md` | MATLAB or CLI fallback | state ready |
| execute code | bridge interface | MATLAB | smoke script runs |
| list variables | VariableSummary schema | MATLAB workspace | variable list |
| safe inspect | VariableSummary policy | MATLAB workspace | no large dump |
| warning/error capture | ExecutionRecord policy | MATLAB | structured warning/error |
| figure capture | FigureRecord policy | MATLAB figure export | recent figure listed |
| execution history | `.wenyu/runtime` records | filesystem | execution JSON exists |

## Figure And Manuscript Layer

| Capability | Reproduction Artifact | Required Service | Validation |
|---|---|---|---|
| Top-journal figure gate | `docs/05-top-journal-paper-and-figure-gates.md` | plotting backend | figure contract filled |
| Mechanism figure library | `mechanism-library/apex_mechanism_figure_library_20260703.md` | none for planning | selected figure family |
| Python plotting toolkit | documented path contract | matplotlib | PDF/PNG exported |
| MATLAB plotting toolkit | documented path contract | MATLAB | PDF/PNG exported |
| Figure audit | output audit contract | Python audit script | nonblank file check |
| Journal router | overlay and docs | none for planning | venue gate selected |

## Zed UI Layer

| Capability | Reproduction Artifact | Required Service | Validation |
|---|---|---|---|
| MATLAB Runtime Dashboard | described in overview | WenyuZedG/Zed fork | UI visible |
| Variables panel | described in overview | MATLAB bridge | variable rows visible |
| Matrix Explorer seed | described in overview | MATLAB bridge | inspect/slice works |
| Plot History seed | described in overview | MATLAB bridge | recent figure listed |
| Chinese UI | WenyuZedG fork | rebuilt binary | manual UI check |

## Current Known Gaps To Reproduce Carefully

- Full Zed source patches are not included in this text-only repository.
- Private paper PDFs and local databases are not included.
- Local Qwen supervisor may be degraded if models are not installed.
- MATLAB features require a licensed MATLAB installation or a working CLI fallback.
- Full UI reproduction requires a compatible WenyuZedG/Zed fork.
- Journal policies can change; verify official author instructions before submission.

