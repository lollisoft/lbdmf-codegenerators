param(
    [string]$ImagesTxt  = "images.txt",
    [string]$BaseRoot   = "Q:\Develop\Projects\ReferenzProjekte\XAF",
    [string]$AssetsDir  = ".\Assets",
    [string]$ImagesXml  = ".\images.xml",
    [string]$OldPrefix  = "lbDMFManager",
    [string]$NewPrefix  = "XAFSolution"
)

$ErrorActionPreference = "Stop"

# Multi-base source configurations matching KIBootstrapV1.ps1:
# - Renamable project folder: lbDMFManager -> XAFSolution (target uses {$ApplicationName})
# - Fixed companion folder:   lbDMF2XAF    -> lbDMF2XAF   (target stays lbDMF2XAF)
$sourceConfigs = @(
    @{ Name = $OldPrefix;  SourceDir = (Join-Path $BaseRoot $OldPrefix);  AssetRoot = $NewPrefix;  TargetRoot = '{$ApplicationName}'; RenamePaths = $true },
    @{ Name = "lbDMF2XAF"; SourceDir = (Join-Path $BaseRoot "lbDMF2XAF"); AssetRoot = "lbDMF2XAF"; TargetRoot = "lbDMF2XAF";          RenamePaths = $false }
)

$activeCfg = $null
$curSubDir = ""
$seenKeys  = @{}
$xmlLines  = @('<?xml version="1.0" encoding="UTF-8"?>', '<images>')

foreach ($rawLine in Get-Content -Path $ImagesTxt -Encoding Default) {
    $line = $rawLine.Trim()
    if ($line -match "^(?:Verzeichnis von|Directory of)\s+(.+)$") {
        $fullDir = $Matches[1].Trim()
        $activeCfg = $null
        $curSubDir = ""

        foreach ($cfg in $sourceConfigs) {
            if ($fullDir.Equals($cfg.SourceDir, [System.StringComparison]::OrdinalIgnoreCase) -or
                $fullDir.StartsWith($cfg.SourceDir + "\", [System.StringComparison]::OrdinalIgnoreCase)) {
                $activeCfg = $cfg
                $curSubDir = $fullDir.Substring($cfg.SourceDir.Length).TrimStart("\")
                break
            }
        }
    }
    elseif ($null -ne $activeCfg -and $line -match "^\d{2}\.\d{2}\.\d{4}\s+\d{2}:\d{2}\s+[\d\.,]+\s+(.+)$") {
        $fileName = $Matches[1].Trim()
        if ($curSubDir -match "(^|\\)(bin|obj|\.vs)(\\|$)") { continue }

        $srcRel = if ($curSubDir) { "$curSubDir\$fileName" } else { $fileName }
        $key = "$($activeCfg.Name)|$srcRel"
        if ($seenKeys.ContainsKey($key)) { continue }
        $seenKeys[$key] = $true

        if ($activeCfg.RenamePaths) {
            $assetRel  = $srcRel.Replace($OldPrefix, $NewPrefix)
            $targetRel = $assetRel.Replace($NewPrefix, '{$ApplicationName}')
        }
        else {
            # Keep lbDMF2XAF folder prefix intact in Assets\ and target output
            $assetRel  = Join-Path $activeCfg.AssetRoot $srcRel
            $targetRel = Join-Path $activeCfg.TargetRoot $srcRel
        }

        $targetDir = Split-Path -Parent $targetRel

        # Copy binary file into template Assets\ folder
        $srcFull     = Join-Path $activeCfg.SourceDir $srcRel
        $assetFull   = Join-Path $AssetsDir $assetRel
        $assetFolder = Split-Path -Parent $assetFull
        if (-not (Test-Path $assetFolder)) { New-Item -ItemType Directory -Path $assetFolder -Force | Out-Null }
        if (Test-Path $srcFull) { Copy-Item $srcFull $assetFull -Force }

        # Emit XML entry for copy_images.xsl
        $xmlLines += "  <file src=`"$assetRel`" path=`"$targetRel`" dir=`"$targetDir`" />"
    }
}

$xmlLines += '</images>'
[System.IO.File]::WriteAllLines($ImagesXml, $xmlLines, (New-Object System.Text.UTF8Encoding($false)))
Write-Host "Created $ImagesXml with $($seenKeys.Count) entries and populated $AssetsDir."
