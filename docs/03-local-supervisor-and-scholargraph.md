# 03. Local Supervisor And ScholarGraph

## Purpose

The local supervisor and ScholarGraph are separate layers:

- Local supervisor: checks quality, preflight, review, and revision risk.
- ScholarGraph / research memory: retrieves papers, figures, mechanisms, formulas, and local evidence candidates.

Neither layer should be treated as ground truth. They are local evidence and critique tools.

## Local Supervisor

Typical health endpoint:

```text
http://127.0.0.1:8765/health
```

Expected healthy response shape:

```json
{
  "status": "ok",
  "ollama_reachable": true,
  "model_available": true,
  "model": "qwen3:8b",
  "review_model": "qwen3-paper-reviewer:8b",
  "review_model_available": true
}
```

Degraded state must be allowed:

```json
{
  "status": "degraded",
  "ollama_reachable": true,
  "model_available": false,
  "review_model_available": false
}
```

If degraded, Wenyu should report that local review was unavailable and continue with safer claims.

## ScholarGraph

Typical health endpoint:

```text
http://127.0.0.1:8766/health
```

Expected response:

```json
{
  "schema_version": "scholargraph-api-v1",
  "status": "ok",
  "service": "wenyu-scholargraph-os",
  "local_only": true
}
```

## Research Memory Structure

Recommended root:

```text
<RESEARCH_MEMORY_ROOT>/
  cards/
  cards_deep/
  papers_pdf/
  papers_text/
  innovation/
  hypothesis_lab/
  mechanism_cards/
  mechanism_extreme_v2/
  mechanism_extreme_depth_v4/
  mechanism_evidence_chain_v3/
  mechanism_depth/
  evidence_critic/
  page_level_verification/
  research_world_model/
  apex_paper_quality_world_model/
  simulation_templates/
  simulation_experiments/
  simulation_audits/
  reports/
  scripts/
```

## Query Commands

Research memory:

```powershell
python "<RESEARCH_MEMORY_ROOT>\scripts\wenyu_research_memory_query.py" "<question>" --cards 5 --chunks 6
```

World model:

```powershell
python "<RESEARCH_MEMORY_ROOT>\scripts\wenyu_world_model_query.py" "<mechanism or paper idea>" --limit 8
```

Topic selector:

```powershell
python "<RESEARCH_MEMORY_ROOT>\scripts\wenyu_world_model_topic_selector.py" "<research direction>" --limit 6
```

Claim verifier:

```powershell
python "<RESEARCH_MEMORY_ROOT>\scripts\wenyu_claim_verifier.py" "<claim>" --limit 6
```

Evidence critic:

```powershell
python "<RESEARCH_MEMORY_ROOT>\scripts\wenyu_evidence_critic_query.py" "<claim or topic>" --limit 5
```

## Required Evidence Boundary

Every strong condensed-matter claim should distinguish:

```text
local evidence:
paper/card confidence:
formula/model anchor:
page-level status:
inference:
hypothesis:
missing verification:
reviewer attack point:
next verification action:
```

## Common Failure Modes

- Local paper card exists but PDF is missing.
- Metadata and PDF do not match.
- Formula is found by text search but not page-verified.
- Local novelty looks strong but global novelty is unverified.
- Mechanism card is a useful scaffold but not proof.
- Local supervisor is degraded and cannot review.

Report these explicitly.

