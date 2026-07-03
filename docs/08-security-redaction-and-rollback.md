# 08. Security, Redaction, And Rollback

## Never Commit

Do not commit:

- API keys
- tokens
- cookies
- account names
- full `settings.json` with secrets
- raw `config.toml` if it contains keys
- private paper PDFs
- private MATLAB data
- generated raw simulation datasets unless explicitly intended
- copied third-party figures
- local database dumps
- logs containing prompts, secrets, or private paths

## Use Placeholders

Use:

```text
<OPENAI_COMPATIBLE_BASE_URL>
<API_KEY_FROM_ENV>
<WORKSPACE_ROOT>
<RESEARCH_MEMORY_ROOT>
<SCHOLARGRAPH_ROOT>
<MATLAB_BRIDGE_ROOT>
<USERPROFILE>
```

## Redaction Scan

Run:

```powershell
& ".\scripts\redaction-check.ps1"
```

The script scans for common key/token patterns. It is not perfect. Manually inspect before publishing.

## Rollback

The deployment script should create backups:

```text
custom-models.json.bak-before-wenyu-codex55-apex-<timestamp>
config.toml.bak-before-wenyu-codex55-apex-<timestamp>
settings.json.bak-before-wenyu-codex55-apex-<timestamp>
```

Rollback steps:

1. Stop WenyuZedG.
2. Restore backups.
3. Restart max proxy.
4. Relaunch Zed/WenyuZedG.
5. Re-run health checks.

## Public Release Boundary

This repository intentionally publishes text, templates, and contracts.

It does not publish:

- the user's private model relay credentials
- the user's full local research database
- the user's raw paper library
- private local figures
- executable Wenyu/Zed binaries
- the full dirty Zed source tree

This keeps the reproduction useful without leaking private research infrastructure.

