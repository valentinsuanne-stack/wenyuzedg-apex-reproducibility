# 00. System Overview

## Goal

WenyuZedG turns a Zed-like editor into a research IDE for MATLAB-heavy condensed-matter / quantum-theory work.

The system is designed around runtime awareness:

- code and project files
- MATLAB session state
- MATLAB workspace variables
- matrix summaries
- warnings and errors
- generated figures
- execution history
- local paper memory
- local reviewer checks
- journal-quality manuscript gates
- top-journal figure gates

## Architecture

```text
┌─────────────────────────────────────────────────────────────────────┐
│ User                                                                │
└──────────────┬──────────────────────────────────────────────────────┘
               │
               v
┌─────────────────────────────────────────────────────────────────────┐
│ WenyuZedG / Zed Agent UI                                            │
│ - agent panel                                                       │
│ - act/plan mode                                                     │
│ - full-access mode                                                  │
│ - MATLAB runtime dashboard                                          │
│ - variables / matrix / plot-history views                           │
└──────────────┬──────────────────────────────────────────────────────┘
               │ ACP / model calls / tools
               v
┌─────────────────────────────────────────────────────────────────────┐
│ Codex-compatible ACP agent                                          │
│ - Wenyu model selection                                             │
│ - tool routing                                                      │
│ - local supervisor hooks                                            │
│ - MATLAB runtime tool permission gate                               │
└──────────────┬──────────────────────────────────────────────────────┘
               │
               v
┌─────────────────────────────────────────────────────────────────────┐
│ Apex model alias and Wenyu max proxy                                │
│ - local alias: wenyu-codex-5.5-apex                                 │
│ - upstream relay model: configurable OpenAI-compatible model         │
│ - reasoning effort forcing / fallback                               │
│ - safe instruction overlay                                          │
└──────────────┬──────────────────────────────────────────────────────┘
               │
               ├─────────────────────────────┐
               │                             │
               v                             v
┌──────────────────────────────┐  ┌──────────────────────────────────┐
│ Local supervisor / reviewer  │  │ ScholarGraph / research memory   │
│ - Qwen-style review          │  │ - paper cards                    │
│ - preflight                  │  │ - figure cards                   │
│ - review                     │  │ - mechanisms                     │
│ - fail-open if unavailable   │  │ - formulas and page evidence     │
└──────────────────────────────┘  └──────────────────────────────────┘
               │
               v
┌─────────────────────────────────────────────────────────────────────┐
│ MATLAB Runtime Bridge                                               │
│ - start/attach session                                              │
│ - execute code / script / section                                   │
│ - list workspace variables                                          │
│ - inspect safe summaries                                            │
│ - capture warnings/errors                                           │
│ - list/export figures                                               │
│ - record execution history                                          │
└─────────────────────────────────────────────────────────────────────┘
```

## Key Design Choices

1. Use an external MATLAB Runtime Bridge first.
   This is less invasive than baking MATLAB integration deeply into Zed at the beginning.

2. Keep model routing separate from research memory.
   The upstream model can change, while the local research memory, journal gates, and MATLAB bridge remain stable.

3. Treat local model review as a supervisor, not an oracle.
   If the local reviewer is unavailable, the system reports degraded state and continues safely.

4. Treat figures as evidence objects.
   A figure must have data provenance, variables, units, baselines, uncertainty, and a caption claim boundary.

5. Treat journal gates as quality gates, not acceptance promises.
   Nature Physics, PRX, PRL, PRB, and related venues are used to calibrate claim scope, evidence depth, and figure requirements.

## What Is Reproducible From This Repository

This repository gives enough text to reproduce:

- the routing architecture
- the config file shapes
- the full-stack startup sequence
- the Apex instruction overlay
- the MATLAB bridge interface
- the research-memory layer contract
- the top-journal paper and figure quality gates
- the mechanism-figure library
- the security and redaction process

It does not include:

- private API keys
- private local databases
- raw PDFs
- raw MATLAB outputs
- copied third-party figures
- binaries
- upstream Zed source code

