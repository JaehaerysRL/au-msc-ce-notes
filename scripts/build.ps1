<#
.SYNOPSIS
    Local LaTeX build helper for au-msc-ce-notes.

.EXAMPLE
    .\scripts\build.ps1 -All
    .\scripts\build.ps1 deep-learning
    .\scripts\build.ps1 -Changed
    .\scripts\build.ps1 -Clean
#>
[CmdletBinding(DefaultParameterSetName = 'BySlug')]
param(
    [Parameter(ParameterSetName = 'BySlug', Position = 0)]
    [string[]]$Slug,

    [Parameter(ParameterSetName = 'All')]
    [switch]$All,

    [Parameter(ParameterSetName = 'Changed')]
    [switch]$Changed,

    [Parameter(ParameterSetName = 'Clean')]
    [switch]$Clean
)

$ErrorActionPreference = 'Stop'
$RepoRoot = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path

function Get-AllTargets {
    $targets = @()

    $coursesDir = Join-Path $RepoRoot 'courses'
    if (Test-Path $coursesDir) {
        Get-ChildItem -Path $coursesDir -Directory | Sort-Object Name | ForEach-Object {
            $mainTex = Join-Path $_.FullName 'main.tex'
            if (Test-Path $mainTex) {
                $targets += [PSCustomObject]@{
                    Slug = $_.Name
                    Dir  = $_.FullName
                    Rc   = Join-Path $RepoRoot '.latexmkrc'
                }
            }
        }
    }

    $methodologyMain = Join-Path $RepoRoot 'methodology\main.tex'
    if (Test-Path $methodologyMain) {
        $targets += [PSCustomObject]@{
            Slug = 'methodology'
            Dir  = Join-Path $RepoRoot 'methodology'
            Rc   = Join-Path $RepoRoot '.latexmkrc'
        }
    }

    return $targets
}

$AllTargets = Get-AllTargets
if ($AllTargets.Count -eq 0) {
    Write-Error "No build targets found (expected courses/<slug>/main.tex or methodology/main.tex)."
    exit 1
}

if ($Clean) {
    foreach ($t in $AllTargets) {
        $buildDir = Join-Path $t.Dir 'build'
        if (Test-Path $buildDir) {
            Remove-Item -Path $buildDir -Recurse -Force
            Write-Host "Cleaned $($t.Slug)/build" -ForegroundColor DarkGray
        }
    }
    $distDir = Join-Path $RepoRoot 'dist'
    if (Test-Path $distDir) {
        Remove-Item -Path $distDir -Recurse -Force
        Write-Host "Cleaned dist/" -ForegroundColor DarkGray
    }
    exit 0
}

$SelectedTargets = @()

switch ($PSCmdlet.ParameterSetName) {
    'All' {
        $SelectedTargets = $AllTargets
    }
    'Changed' {
        $gitLines = @(git -C $RepoRoot status --porcelain=v1)
        if ($LASTEXITCODE -ne 0) {
            Write-Error "Failed to run git status in $RepoRoot."
            exit 1
        }

        $changedFiles = @()
        foreach ($line in $gitLines) {
            if ([string]::IsNullOrWhiteSpace($line)) { continue }
            $rawPath = $line.Substring(3).Trim()
            if ($rawPath -match '^.+ -> (.+)$') {
                $rawPath = $Matches[1]
            }
            $rawPath = $rawPath.Trim('"') -replace '\\', '/'
            $changedFiles += $rawPath
        }

        if ($changedFiles.Count -eq 0) {
            Write-Host "No uncommitted changes detected; nothing to build." -ForegroundColor Yellow
            exit 0
        }

        $rebuildAll = $false
        $matchedSlugs = New-Object System.Collections.Generic.HashSet[string]

        foreach ($f in $changedFiles) {
            if ($f -match '^(common/|bib/|\.latexmkrc$)') {
                $rebuildAll = $true
                break
            }
            if ($f -match '^courses/([^/]+)/') {
                [void]$matchedSlugs.Add($Matches[1])
            }
            elseif ($f -match '^methodology/') {
                [void]$matchedSlugs.Add('methodology')
            }
        }

        if ($rebuildAll) {
            Write-Host "Shared files modified (common/bib/.latexmkrc); building all targets." -ForegroundColor Cyan
            $SelectedTargets = $AllTargets
        }
        else {
            $SelectedTargets = @($AllTargets | Where-Object { $matchedSlugs.Contains($_.Slug) })
            if ($SelectedTargets.Count -eq 0) {
                Write-Host "Changed files do not affect any LaTeX book targets; nothing to build." -ForegroundColor Yellow
                exit 0
            }
        }
    }
    'BySlug' {
        if (-not $Slug -or $Slug.Count -eq 0) {
            Write-Host "Available targets:" -ForegroundColor Cyan
            $AllTargets | ForEach-Object { Write-Host "  - $($_.Slug)" }
            Write-Host "`nUsage: .\scripts\build.ps1 <slug> | -All | -Changed | -Clean"
            exit 0
        }

        foreach ($s in $Slug) {
            $match = $AllTargets | Where-Object { $_.Slug -eq $s }
            if (-not $match) {
                $valid = ($AllTargets | ForEach-Object { $_.Slug }) -join ', '
                Write-Error "Unknown target '$s'. Valid targets: $valid"
                exit 1
            }
            $SelectedTargets += $match
        }
    }
}

$DistDir = Join-Path $RepoRoot 'dist'
if (-not (Test-Path $DistDir)) {
    New-Item -ItemType Directory -Path $DistDir | Out-Null
}

$Results = @()
$Failed = $false

foreach ($target in $SelectedTargets) {
    Write-Host "`n==> Building [$($target.Slug)]..." -ForegroundColor Cyan
    Push-Location $target.Dir
    try {
        & latexmk -r $target.Rc main.tex
        $code = $LASTEXITCODE
    }
    finally {
        Pop-Location
    }

    $builtPdf = Join-Path $target.Dir 'build\main.pdf'
    $distPdf = Join-Path $DistDir "$($target.Slug).pdf"

    if ($code -eq 0 -and (Test-Path $builtPdf)) {
        Copy-Item -Path $builtPdf -Destination $distPdf -Force
        $sizeKB = [Math]::Round((Get-Item $distPdf).Length / 1KB, 1)
        $Results += [PSCustomObject]@{
            Target = $target.Slug
            Status = 'OK'
            SizeKB = $sizeKB
            Output = "dist/$($target.Slug).pdf"
        }
    }
    else {
        $Failed = $true
        $Results += [PSCustomObject]@{
            Target = $target.Slug
            Status = "FAILED ($code)"
            SizeKB = 0
            Output = '-'
        }
    }
}

Write-Host "`n=== Build Summary ===" -ForegroundColor Cyan
$Results | Format-Table -AutoSize

if ($Failed) {
    exit 1
}
exit 0
