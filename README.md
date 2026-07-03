# WenyuZedG Apex Reproducibility Kit

This repository is a text-only reproducibility package for a WenyuZedG-style research IDE stack.

It documents how to reproduce the architecture, safety boundaries, runtime services, MATLAB runtime bridge, local research memory integration, local supervisor route, top-journal paper gates, and mechanism-figure workflow.

It does not contain private API keys, user accounts, raw paper PDFs, private MATLAB outputs, local database dumps, or copied third-party figures.

## What This Reproduces

The target system is a modified Zed-based research IDE workflow for condensed-matter / quantum-theory research:

```text
User
  -> WenyuZedG / Zed Agent UI
  -> Codex-compatible ACP agent
  -> Wenyu Apex model alias
  -> upstream model relay
  -> local supervisor / reviewer when available
  -> ScholarGraph / local paper memory
  -> MATLAB Runtime Bridge
  -> MATLAB workspace, variables, figures, warnings, errors, and execution history
  -> Wenyu synthesis with journal and figure quality gates
```

## Core Components

- Apex model alias and instruction overlay.
- Wenyu max proxy for model alias routing and reasoning-effort forcing.
- Codex ACP / Zed agent-server configuration.
- Local supervisor route for Qwen-style review.
- ScholarGraph / local research-memory route.
- MATLAB Runtime Bridge route.
- MATLAB runtime records under `.wenyu/runtime`.
- Top-journal paper and figure quality gates.
- Mechanism-figure library for symmetry breaking, topology, many-body, quantum-materials, and reviewer-defense diagrams.
- One-command full-stack startup pattern.
- Redaction and rollback rules.

## Important Boundary

This is not a trained or fine-tuned model. The Apex model is an instruction overlay and routing alias layered over an upstream model. It improves workflow behavior by enforcing context selection, verification, paper-quality gates, figure gates, and safety boundaries.

It cannot guarantee publication, novelty, truth, accepted journal status, correct simulations, or correct local environment setup unless the corresponding checks are actually run.

## Quick Start

Read these files in order:

1. [docs/00-system-overview.md](docs/00-system-overview.md)
2. [docs/01-reproducible-installation.md](docs/01-reproducible-installation.md)
3. [docs/02-model-routing-and-apex-overlay.md](docs/02-model-routing-and-apex-overlay.md)
4. [docs/03-local-supervisor-and-scholargraph.md](docs/03-local-supervisor-and-scholargraph.md)
5. [docs/04-matlab-runtime-bridge.md](docs/04-matlab-runtime-bridge.md)
6. [docs/05-top-journal-paper-and-figure-gates.md](docs/05-top-journal-paper-and-figure-gates.md)
7. [docs/06-mechanism-figure-library.md](docs/06-mechanism-figure-library.md)
8. [docs/07-validation-and-troubleshooting.md](docs/07-validation-and-troubleshooting.md)
9. [docs/08-security-redaction-and-rollback.md](docs/08-security-redaction-and-rollback.md)

## Templates

Configuration templates are under [configs](configs/). They intentionally use placeholders such as:

```text
<OPENAI_COMPATIBLE_BASE_URL>
<API_KEY_FROM_ENV>
<WORKSPACE_ROOT>
<SCHOLARGRAPH_ROOT>
<MATLAB_BRIDGE_ROOT>
```

Do not replace these placeholders with real secrets before publishing a fork.

## Validation Philosophy

A reproduction is not complete until these checks pass:

- Zed or a compatible ACP client can start the Wenyu agent.
- The Apex alias resolves to the intended upstream model through the relay.
- The local supervisor health endpoint is reachable or explicitly reported as unavailable.
- ScholarGraph health endpoint is reachable or explicitly reported as unavailable.
- MATLAB Runtime Bridge can report state.
- A MATLAB smoke script can run when MATLAB is installed.
- Variables are summarized safely and large matrices are not dumped into the model context.
- Figure outputs are exported and audited when figure generation is actually run.
- No key, token, account, private path, or raw private data is committed.

## Example Workstation Layout

Use placeholders when documenting or publishing your own environment:

```text
workspace root: <WORKSPACE_ROOT>
WenyuZedG runtime: <WORKSPACE_ROOT>\Wenyu-ZedG
Zed source tree: <WORKSPACE_ROOT>\zed-source
MATLAB Runtime Bridge: <ZED_SOURCE_ROOT>\tools\matlab-runtime-bridge
research memory root: <RESEARCH_MEMORY_ROOT>
ScholarGraph root: <SCHOLARGRAPH_ROOT>
```

Do not publish private machine paths, account names, or secrets.
