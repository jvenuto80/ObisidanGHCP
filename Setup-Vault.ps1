<#
.SYNOPSIS
    Sets up an Obsidian vault with the ObsidianGHCP folder structure, templates, and VS Code prompt file.

.DESCRIPTION
    Choose a new private workflow workspace or the original wiki-only layout.

.PARAMETER WorkflowRoot
    New directory outside this repository for Vault, Brain and workspace prompts/skills.

.PARAMETER VaultPath
    Path to your Obsidian vault folder. Will be created if it doesn't exist.

.PARAMETER PromptScope
    Where to install the prompt file:
    - "workspace" (default) installs in the current directory
    - "global" installs to the VS Code user prompt directory

.EXAMPLE
    .\Setup-Vault.ps1 -WorkflowRoot ..\PrivateWorkspace
    .\Setup-Vault.ps1 -VaultPath ..\Vault -PromptScope global
#>

[CmdletBinding(DefaultParameterSetName = 'Wiki')]
param(
    [Parameter(Mandatory, ParameterSetName = 'Workflow')]
    [string]$WorkflowRoot,

    [Parameter(Mandatory, ParameterSetName = 'Wiki')]
    [string]$VaultPath,

    [Parameter(ParameterSetName = 'Wiki')]
    [ValidateSet("workspace", "global")]
    [string]$PromptScope = "workspace"
)

$ErrorActionPreference = "Stop"
$destination = if ($PSCmdlet.ParameterSetName -eq 'Workflow') { $WorkflowRoot } else { $VaultPath }
$destination = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($destination)
$separator = [IO.Path]::DirectorySeparatorChar
if (($destination.TrimEnd($separator) + $separator).StartsWith(
    $PSScriptRoot + $separator, [StringComparison]::OrdinalIgnoreCase)) {
    throw "Choose a private destination outside this repository."
}

if ($PSCmdlet.ParameterSetName -eq 'Workflow') {
    if (Test-Path -LiteralPath $destination) {
        throw "Choose a new directory. Existing workspaces are never overwritten."
    }
    New-Item -ItemType Directory -Path $destination | Out-Null
    Set-Content -LiteralPath (Join-Path $destination '.gitignore') -Value '*' -Encoding ascii
    foreach ($folder in 'projects', 'journal/daily', 'journal/weekly', 'library', 'archive', 'inbox', 'drafts') {
        New-Item -ItemType Directory -Path (Join-Path $destination "Vault/$folder") -Force | Out-Null
    }
    foreach ($folder in 'Vault', 'Brain', '.github/prompts', '.github/skills') {
        $source = if ($folder.StartsWith('.github')) { $folder } else { "templates/$folder" }
        $target = Join-Path $destination $folder
        New-Item -ItemType Directory -Path $target -Force | Out-Null
        $sourceRoot = Join-Path $PSScriptRoot $source
        $filter = switch ($folder) {
            '.github/prompts' { '*.prompt.md' }
            '.github/skills' { 'SKILL.md' }
            default { '*.md' }
        }
        Get-ChildItem -LiteralPath $sourceRoot -File -Recurse -Filter $filter |
            Where-Object { $_.Name -notlike '*.local.*' -and $_.Name -ne 'obsidian-vault.prompt.md' } |
            ForEach-Object {
                $relative = $_.FullName.Substring($sourceRoot.Length + 1)
                $file = Join-Path $target $relative
                New-Item -ItemType Directory -Path (Split-Path -Parent $file) -Force | Out-Null
                Copy-Item -LiteralPath $_.FullName -Destination $file
            }
    }
    Write-Host 'Open the workspace in VS Code and only its Vault folder in Obsidian.'
    return
}

$VaultPath = $destination

Write-Host "`n=============================================" -ForegroundColor Yellow
Write-Host "  ObsidianGHCP Vault Setup" -ForegroundColor Yellow
Write-Host "  Vault: $VaultPath" -ForegroundColor Yellow
Write-Host "=============================================`n" -ForegroundColor Yellow

# --- Create folder structure ---
$folders = @(
    "wiki/concepts",
    "wiki/entities",
    "wiki/sources",
    "wiki/projects",
    "daily",
    "inbox",
    "templates"
)

foreach ($folder in $folders) {
    $fullPath = Join-Path $VaultPath $folder
    if (-not (Test-Path $fullPath)) {
        New-Item -ItemType Directory -Path $fullPath -Force | Out-Null
        Write-Host "  Created: $folder/" -ForegroundColor Green
    } else {
        Write-Host "  Exists:  $folder/" -ForegroundColor DarkGray
    }
}

# --- Create index files ---
$today = Get-Date -Format "yyyy-MM-dd"

$indexFiles = @{
    "wiki/index.md" = @"
---
type: index
updated: $today
---

# Wiki Index

Master catalog of all knowledge in this vault.

## Projects
- _No projects yet. Ask Copilot to "ingest" a project._

## Concepts
- _No concepts yet. Ask Copilot to "ingest" a topic._

## Entities
- _No entities yet._

## Sources
- _No sources yet. Ask Copilot to "ingest" a URL or article._

---

> To add knowledge: type ``#obsidian-vault`` in Copilot chat, then "ingest [topic]"
> To query: "what do I know about X?"
> To maintain: "lint the vault"
"@

    "wiki/hot.md" = @"
---
type: hot-cache
updated: $today
---

# Hot Cache

Recent context summary. Read this first in any new session.

## Latest Session: $today
- Vault created with ObsidianGHCP structure
- No content ingested yet
"@

    "wiki/log.md" = @"
---
type: log
updated: $today
---

# Operation Log

Append-only log of vault operations.

| Date | Operation | Details |
|------|-----------|---------|
| $today | SCAFFOLD | Initial vault structure created via ObsidianGHCP |
"@

    "wiki/overview.md" = @"
---
type: overview
updated: $today
---

# Vault Overview

Knowledge vault managed through VS Code with GitHub Copilot.

## Purpose
- Capture and organize knowledge from projects, research, and learning
- Create cross-referenced notes with Obsidian wikilinks
- Query accumulated knowledge across sessions

## Stats
- **Created**: $today
- **Concepts**: 0
- **Entities**: 0
- **Sources**: 0
- **Projects**: 0
"@
}

foreach ($file in $indexFiles.GetEnumerator()) {
    $fullPath = Join-Path $VaultPath $file.Key
    if (-not (Test-Path $fullPath)) {
        $file.Value | Out-File -FilePath $fullPath -Encoding utf8
        Write-Host "  Created: $($file.Key)" -ForegroundColor Green
    } else {
        Write-Host "  Exists:  $($file.Key)" -ForegroundColor DarkGray
    }
}

# --- Create templates ---
$templates = @{
    "templates/concept.md" = @"
---
type: concept
created: {{date}}
aliases: []
tags: [concept]
related: []
---

# {{title}}

## Summary


## Details


## Related
-$(' ')
"@

    "templates/entity.md" = @"
---
type: entity
created: {{date}}
aliases: []
tags: [entity]
category: # person | tool | service | org
related: []
---

# {{title}}

## Overview


## Key Facts


## Related
-$(' ')
"@

    "templates/source.md" = @"
---
type: source
created: {{date}}
aliases: []
tags: [source]
source_url:$(' ')
source_type: # article | doc | video | book | repo
related: []
---

# {{title}}

## Summary


## Key Takeaways
-$(' ')

## Extracted Concepts
-$(' ')

## Related
-$(' ')
"@

    "templates/project.md" = @"
---
type: project
created: {{date}}
aliases: []
tags: [project]
status: # active | completed | paused
repo:$(' ')
related: []
---

# {{title}}

## Overview


## Architecture


## Key Decisions
-$(' ')

## Related
-$(' ')
"@

    "templates/daily.md" = @"
---
type: daily
created: {{date}}
tags: [daily]
---

# {{date}}

## Tasks
- [ ]$(' ')

## Notes


## Learned

"@
}

foreach ($file in $templates.GetEnumerator()) {
    $fullPath = Join-Path $VaultPath $file.Key
    if (-not (Test-Path $fullPath)) {
        $file.Value | Out-File -FilePath $fullPath -Encoding utf8
        Write-Host "  Created: $($file.Key)" -ForegroundColor Green
    } else {
        Write-Host "  Exists:  $($file.Key)" -ForegroundColor DarkGray
    }
}

# --- Install prompt file ---
$scriptDir = $PSScriptRoot
$promptSource = Join-Path $scriptDir "prompt/obsidian-vault.prompt.md"

if ($PromptScope -eq "global") {
    if ($IsWindows -or $env:OS -match "Windows") {
        $promptDest = Join-Path $env:APPDATA "Code/User/prompts"
    } else {
        $promptDest = Join-Path $HOME ".config/Code/User/prompts"
    }
} else {
    $promptDest = Join-Path (Get-Location) ".github/prompts"
}

if (-not (Test-Path $promptDest)) {
    New-Item -ItemType Directory -Path $promptDest -Force | Out-Null
}

$promptFile = Join-Path $promptDest "obsidian-vault.prompt.md"
if (Test-Path -LiteralPath $promptFile) {
    Write-Warning "Existing prompt preserved. Review it for embedded paths before use."
} else {
    Copy-Item -LiteralPath $promptSource -Destination $promptFile
}

# --- Done ---
Write-Host "`n=============================================" -ForegroundColor Yellow
Write-Host "  DONE!" -ForegroundColor Yellow
Write-Host "=============================================`n" -ForegroundColor Yellow
Write-Host "Next steps:" -ForegroundColor White
Write-Host "  1. Open '$VaultPath' in Obsidian (Manage Vaults > Open folder as vault)" -ForegroundColor White
Write-Host "  2. In VS Code Copilot chat, type # and select 'obsidian-vault'" -ForegroundColor White
Write-Host "  3. Try: 'ingest [a topic you're learning]'" -ForegroundColor White
Write-Host ""

Write-Host "Select the private wiki folder explicitly in chat; its path is not stored in the prompt."
