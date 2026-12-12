<#
.SYNOPSIS
    Tanglish Testing Buddy Installer v1.1.0 for Windows PowerShell.
.DESCRIPTION
    Installs, upgrades, or uninstalls the tanglish-testing-buddy skill across
    Antigravity (workspace & global), Claude Code, and Cowork-style (~/.agents/skills) paths.
#>
[CmdletBinding()]
param(
    [switch]$DryRun,
    [switch]$Uninstall,
    [switch]$Force,
    [switch]$WorkspaceOnly,
    [switch]$UserOnly
)

$ErrorActionPreference = "Stop"
$SkillName = "tanglish-testing-buddy"
$Version = "1.1.0"
$MinNodeMajor = 18
$SourceDir = Join-Path $PSScriptRoot "skills\$SkillName"

if ($WorkspaceOnly -and $UserOnly) {
    Write-Error "Error: -WorkspaceOnly and -UserOnly cannot be used together."
    exit 1
}

if (-not (Test-Path (Join-Path $SourceDir "SKILL.md"))) {
    Write-Error "Error: Skill source not found at $SourceDir"
    exit 1
}

function Check-Prerequisites {
    Write-Host "Checking prerequisites..."
    $nodeCmd = Get-Command node -ErrorAction SilentlyContinue
    if ($nodeCmd) {
        $nodeVer = (node -v).TrimStart('v')
        $nodeMajor = [int]($nodeVer.Split('.')[0])
        Write-Host "  [OK] node v$nodeVer"
        if ($nodeMajor -lt $MinNodeMajor) {
            Write-Warning "  [WARN] Node.js >= $MinNodeMajor is recommended (found v$nodeVer)."
        }
    } else {
        Write-Warning "  [WARN] node not found. Install Node.js >= $MinNodeMajor."
    }

    if (Get-Command npx -ErrorAction SilentlyContinue) {
        Write-Host "  [OK] npx available"
        try {
            $pwVer = npx --no-install @playwright/cli --version 2>$null
            if ($LASTEXITCODE -eq 0 -and $pwVer) {
                Write-Host "  [OK] @playwright/cli $pwVer"
            } else {
                Write-Warning "  [WARN] @playwright/cli not detected. Install with: npm install -g @playwright/cli"
            }
        } catch {
            Write-Warning "  [WARN] @playwright/cli not detected. Install with: npm install -g @playwright/cli"
        }
    } else {
        Write-Warning "  [WARN] npx not found."
    }
}

function Get-TreeHash([string]$DirPath) {
    if (-not (Test-Path $DirPath)) { return "" }
    $files = Get-ChildItem -Path $DirPath -Recurse -File |
        Where-Object { $_.Name -ne ".skill-manifest.sha256" } |
        Sort-Object FullName
    $lines = foreach ($f in $files) {
        $rel = $f.FullName.Substring($DirPath.Length).TrimStart('\', '/') -replace '\\', '/'
        $hash = (Get-FileHash -Path $f.FullName -Algorithm SHA256).Hash
        "$hash  $rel"
    }
    $joined = ($lines -join "`n")
    $bytes = [System.Text.Encoding]::UTF8.GetBytes($joined)
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $digest = $sha.ComputeHash($bytes)
    return ([System.BitConverter]::ToString($digest) -replace '-', '').ToLowerInvariant()
}

function Test-CustomModifications([string]$TargetPath) {
    if (-not (Test-Path $TargetPath)) { return $false }
    $manifest = Join-Path $TargetPath ".skill-manifest.sha256"
    if (-not (Test-Path $manifest)) { return $true }
    $recorded = (Get-Content -Path $manifest -Raw).Trim()
    $current = Get-TreeHash $TargetPath
    return ($recorded -ne $current)
}

$Targets = @()
if (-not $UserOnly) {
    $Targets += (Join-Path (Get-Location) ".agent\skills\$SkillName")
}
if (-not $WorkspaceOnly) {
    $Targets += (Join-Path $env:USERPROFILE ".gemini\antigravity\skills\$SkillName")
    $Targets += (Join-Path $env:USERPROFILE ".claude\skills\$SkillName")
    $Targets += (Join-Path $env:USERPROFILE ".agents\skills\$SkillName")
}

if ($Uninstall) {
    Write-Host "Uninstalling $SkillName..."
    foreach ($target in $Targets) {
        if (Test-Path $target) {
            if ($DryRun) {
                Write-Host "  [DRY-RUN] Would remove: $target"
            } else {
                Remove-Item -Path $target -Recurse -Force
                Write-Host "  [REMOVED] $target"
            }
        } else {
            Write-Host "  [SKIP] Not installed: $target"
        }
    }
    exit 0
}

Check-Prerequisites
Write-Host ""
Write-Host "Installing $SkillName v$Version..."

$SourceHash = Get-TreeHash $SourceDir

foreach ($target in $Targets) {
    $parentDir = Split-Path -Path $target -Parent
    if ((Test-Path $target) -and (Test-CustomModifications $target) -and (-not $Force)) {
        Write-Host "  [SKIP] Customized files detected at $target (use -Force to overwrite)."
        continue
    }

    if ($DryRun) {
        Write-Host "  [DRY-RUN] Would sync $SourceDir -> $target"
    } else {
        New-Item -ItemType Directory -Force -Path $parentDir | Out-Null
        if (Test-Path $target) {
            Remove-Item -Path $target -Recurse -Force
        }
        Copy-Item -Path $SourceDir -Destination $target -Recurse -Force
        Set-Content -Path (Join-Path $target ".skill-manifest.sha256") -Value $SourceHash -NoNewline
        Write-Host "  [INSTALLED] $target"
    }
}

Write-Host "Done."
