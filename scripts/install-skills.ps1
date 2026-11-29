[CmdletBinding()]
param(
    [string]$Target = "all",
    [switch]$DryRun,
    [switch]$Help
)

$ErrorActionPreference = "Stop"
$Owner = "ai-development-workflow-skills"
$Marker = ".managed-by-ai-development-workflow-skills"
$SkillNames = @("dev-workflow", "dev-design-guardrails", "dev-test-engineering")
$ValidTargets = @("all", "codex", "claude-code", "opencode", "minimax-code", "qoder", "codebuddy")

function Show-Usage {
    @"
Usage: .\scripts\install-skills.ps1 [-Target LIST] [-DryRun] [-Help]

Targets: all, codex, claude-code, opencode, minimax-code, qoder, codebuddy
LIST is comma-separated. Default: all.

Environment overrides (absolute paths):
  AI_SKILLS_AGENTS_DIR      Shared Codex/OpenCode/MiniMax Code/Qoder directory
  AI_SKILLS_CLAUDE_DIR      Claude Code directory
  AI_SKILLS_CODEBUDDY_DIR   CodeBuddy directory
  CODEX_HOME                When set, Codex uses CODEX_HOME/skills
"@
}

if ($Help) {
    Show-Usage
    exit 0
}

$Targets = @($Target.ToLowerInvariant().Split(',') | ForEach-Object { $_.Trim() } | Where-Object { $_ })
if ($Targets.Count -eq 0) {
    throw "Target list is empty. Use -Help for supported targets."
}
foreach ($Name in $Targets) {
    if ($Name -notin $ValidTargets) {
        throw "Unsupported target: $Name. Use -Help for supported targets."
    }
}
$All = $Targets -contains "all"

function Test-Selected([string]$Name) {
    return $All -or ($Targets -contains $Name)
}

function Resolve-AbsolutePath([string]$Label, [string]$Value) {
    if ([string]::IsNullOrWhiteSpace($Value)) { return $null }
    if (-not [System.IO.Path]::IsPathRooted($Value)) {
        throw "$Label must be an absolute path: $Value"
    }
    return [System.IO.Path]::GetFullPath($Value)
}

$HomePath = [System.IO.Path]::GetFullPath($HOME)
$AgentsRoot = Resolve-AbsolutePath "AI_SKILLS_AGENTS_DIR" $env:AI_SKILLS_AGENTS_DIR
if (-not $AgentsRoot) { $AgentsRoot = Join-Path $HomePath ".agents/skills" }
$ClaudeRoot = Resolve-AbsolutePath "AI_SKILLS_CLAUDE_DIR" $env:AI_SKILLS_CLAUDE_DIR
if (-not $ClaudeRoot) { $ClaudeRoot = Join-Path $HomePath ".claude/skills" }
$CodeBuddyRoot = Resolve-AbsolutePath "AI_SKILLS_CODEBUDDY_DIR" $env:AI_SKILLS_CODEBUDDY_DIR
if (-not $CodeBuddyRoot) { $CodeBuddyRoot = Join-Path $HomePath ".codebuddy/skills" }

$CodexRoot = $AgentsRoot
if (-not [string]::IsNullOrWhiteSpace($env:CODEX_HOME)) {
    $CodexHome = Resolve-AbsolutePath "CODEX_HOME" $env:CODEX_HOME
    $CodexRoot = Join-Path $CodexHome "skills"
}

$ScriptDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
$RepositoryRoot = [System.IO.Path]::GetFullPath((Join-Path $ScriptDirectory ".."))
foreach ($SkillName in $SkillNames) {
    $SkillSource = Join-Path $RepositoryRoot $SkillName
    if (-not (Test-Path -LiteralPath (Join-Path $SkillSource "SKILL.md") -PathType Leaf)) {
        throw "Missing source Skill: $(Join-Path $SkillSource 'SKILL.md')"
    }
}

function Copy-SkillContents([string]$Source, [string]$Destination) {
    $SourceRoot = [System.IO.Path]::GetFullPath($Source).TrimEnd([char[]]@([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar))
    $TrimChars = [char[]]@([System.IO.Path]::DirectorySeparatorChar, [System.IO.Path]::AltDirectorySeparatorChar)
    Get-ChildItem -LiteralPath $SourceRoot -Force -Recurse | ForEach-Object {
        $RelativePath = $_.FullName.Substring($SourceRoot.Length).TrimStart($TrimChars)
        $DestinationPath = Join-Path $Destination $RelativePath
        if ($_.PSIsContainer) {
            New-Item -ItemType Directory -Path $DestinationPath -Force | Out-Null
        } else {
            $DestinationParent = Split-Path -Parent $DestinationPath
            New-Item -ItemType Directory -Path $DestinationParent -Force | Out-Null
            Copy-Item -LiteralPath $_.FullName -Destination $DestinationPath -Force
        }
    }
}

function Install-Skill([string]$Source, [string]$Root, [string]$Name) {
    $Destination = Join-Path $Root $Name
    $Existing = Get-Item -LiteralPath $Destination -Force -ErrorAction SilentlyContinue

    if ($Existing) {
        if (($Existing.Attributes -band [System.IO.FileAttributes]::ReparsePoint) -ne 0) {
            Write-Host "SKIP (link/junction is not managed): $Destination"
            return
        }
        if (-not $Existing.PSIsContainer) {
            Write-Host "SKIP (a file already exists at destination): $Destination"
            return
        }

        $MarkerPath = Join-Path $Destination $Marker
        $MarkerContent = $null
        if (Test-Path -LiteralPath $MarkerPath -PathType Leaf) {
            $MarkerContent = (Get-Content -LiteralPath $MarkerPath -Raw).Trim()
        }
        if ($MarkerContent -ne $Owner) {
            Write-Host "SKIP (existing directory is not managed by this repository): $Destination"
            return
        }

        if ($DryRun) {
            Write-Host "UPDATE: $Destination"
        } else {
            Copy-SkillContents $Source $Destination
            Set-Content -LiteralPath $MarkerPath -Value $Owner -NoNewline -Encoding UTF8
            Write-Host "UPDATED: $Destination"
        }
        return
    }

    if ($DryRun) {
        Write-Host "INSTALL: $Destination"
        return
    }

    New-Item -ItemType Directory -Path $Root -Force | Out-Null
    $Stage = Join-Path $Root (".$Name.install.$([guid]::NewGuid().ToString('N'))")
    New-Item -ItemType Directory -Path $Stage | Out-Null
    try {
        Copy-SkillContents $Source $Stage
        Set-Content -LiteralPath (Join-Path $Stage $Marker) -Value $Owner -NoNewline -Encoding UTF8
        Move-Item -LiteralPath $Stage -Destination $Destination
        Write-Host "INSTALLED: $Destination"
    } catch {
        if (Test-Path -LiteralPath $Stage) {
            Remove-Item -LiteralPath $Stage -Recurse -Force
        }
        throw
    }
}

$NeedShared = (Test-Selected "opencode") -or (Test-Selected "minimax-code") -or (Test-Selected "qoder")
if ($NeedShared) {
    foreach ($SkillName in $SkillNames) {
        Install-Skill (Join-Path $RepositoryRoot $SkillName) $AgentsRoot $SkillName
    }
}

if (Test-Selected "codex") {
    if ($CodexRoot -ne $AgentsRoot) {
        foreach ($SkillName in $SkillNames) {
            Install-Skill (Join-Path $RepositoryRoot $SkillName) $CodexRoot $SkillName
        }
    } elseif (-not $NeedShared) {
        foreach ($SkillName in $SkillNames) {
            Install-Skill (Join-Path $RepositoryRoot $SkillName) $AgentsRoot $SkillName
        }
    }
}

if (Test-Selected "claude-code") {
    foreach ($SkillName in $SkillNames) {
        Install-Skill (Join-Path $RepositoryRoot $SkillName) $ClaudeRoot $SkillName
    }
}

if (Test-Selected "codebuddy") {
    foreach ($SkillName in $SkillNames) {
        Install-Skill (Join-Path $RepositoryRoot $SkillName) $CodeBuddyRoot $SkillName
    }
}

if ($DryRun) {
    Write-Host "Dry run complete; no files were changed."
} else {
    Write-Host "Installation complete. Restart or refresh the target agents if needed."
}
