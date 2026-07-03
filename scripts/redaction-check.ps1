$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$patterns = @(
  "sk-[A-Za-z0-9_\-]{20,}",
  "gho_[A-Za-z0-9_]{20,}",
  "github_pat_[A-Za-z0-9_]{20,}",
  "xox[baprs]-[A-Za-z0-9\-]{10,}",
  "AKIA[0-9A-Z]{16}",
  "AIza[0-9A-Za-z\-_]{20,}",
  "-----BEGIN (RSA|OPENSSH|EC|DSA) PRIVATE KEY-----"
)

$files = Get-ChildItem -Path $root -Recurse -File |
  Where-Object {
    $_.FullName -notmatch "\\.git\\" -and
    $_.Extension -in @(".md", ".json", ".toml", ".ps1", ".txt", ".yml", ".yaml")
  }

$hits = @()
foreach ($file in $files) {
  $text = Get-Content -Path $file.FullName -Raw -ErrorAction SilentlyContinue
  foreach ($pattern in $patterns) {
    if ($text -match $pattern) {
      $hits += [pscustomobject]@{
        File = $file.FullName
        Pattern = $pattern
      }
    }
  }
}

if ($hits.Count -gt 0) {
  $hits | Format-Table -AutoSize
  throw "Potential secret patterns found. Redact before publishing."
}

Write-Host "Redaction check passed: no common secret patterns found."

