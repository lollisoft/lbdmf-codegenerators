param(
    [string]$FilesTxt   = "files.txt",
    [string]$BaseRoot   = "Q:\Develop\Projects\ReferenzProjekte\XAF",
    [string]$TargetRoot = ".",
    [string]$OldPrefix  = "lbDMFManager",
    [string]$NewPrefix  = "XAFSolution"
)

$ErrorActionPreference = "Stop"

$sourceConfigs = @(
    @{ Name = $OldPrefix;  SourceDir = (Join-Path $BaseRoot $OldPrefix);  TargetProj = $NewPrefix;  OutputBase = 'Code/XAFProjects/{$ApplicationName}'; RenameFiles = $true },
    @{ Name = "lbDMF2XAF"; SourceDir = (Join-Path $BaseRoot "lbDMF2XAF"); TargetProj = "lbDMF2XAF"; OutputBase = 'Code/XAFProjects/lbDMF2XAF';          RenameFiles = $false }
)

$proto   = "http:"
$xslNs   = "$proto//www.w3.org/1999/XSL/Transform"
$exslNs  = "$proto//exslt.org/common"
$xslHead = "<xsl:stylesheet version=`"1.1`" xmlns:xsl=`"$xslNs`" xmlns:exsl=`"$exslNs`" extension-element-prefixes=`"exsl`">"

function Format-XsltTextContent([string]$text, [string]$oldName) {
    if ([string]::IsNullOrEmpty($text)) { return "" }
    $esc = $text.Replace("&", "&amp;").Replace("<", "&lt;").Replace(">", "&gt;")
    # Emit pure XML CRLF entities without trailing bare LF so output is strictly Windows CRLF
    $esc = $esc.Replace("`r`n", "`n").Replace("`r", "`n").Replace("`n", "&#13;&#10;")
    if (-not [string]::IsNullOrEmpty($oldName)) {
        $esc = $esc.Replace($oldName, '</xsl:text><xsl:value-of select="$ApplicationName"/><xsl:text>')
    }
    return $esc
}

function Sanitize-XmlNCName([string]$name) {
    $clean = $name -replace "[^a-zA-Z0-9_.-]", "_"
    if ($clean -match "^[^a-zA-Z_]") { $clean = "_$clean" }
    return $clean
}

function Write-Utf8NoBom([string]$path, [string]$content) {
    $dir = Split-Path -Parent $path
    if ($dir -and -not (Test-Path -LiteralPath $dir)) {
        New-Item -ItemType Directory -Path $dir -Force | Out-Null
    }
    [System.IO.File]::WriteAllText($path, $content, (New-Object System.Text.UTF8Encoding($false)))
}

# 1. Parse files.txt across all configured base folders
$entries = @()
$activeCfg = $null
$curSubDir = ""

foreach ($rawLine in Get-Content -LiteralPath $FilesTxt -Encoding Default) {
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

        if ($curSubDir -match "BusinessObjects$") {
            $isCore        = $fileName -match "^(ApplicationUser|DesignTime|${OldPrefix}.*DbContext)"
            $isFirstEntity = $fileName -match "^actions(\.Designer)?\.cs$"
            $isT4Template  = $fileName -match "\.(tt|ttinclude|info\.json)$"
            if (-not ($isCore -or $isFirstEntity -or $isT4Template)) { continue }
        }

        $relPath = if ($curSubDir) { "$curSubDir\$fileName" } else { $fileName }
        $key = "$($activeCfg.Name)|$relPath"
        if (-not ($entries | Where-Object { $_.Key -eq $key })) {
            $entries += @{
                Key     = $key
                Config  = $activeCfg
                RelPath = $relPath
            }
        }
    }
}

# 2. Generate individual .xsl files and group them into 2nd-level project drivers
$projects = @{}

foreach ($entry in $entries) {
    $cfg     = $entry.Config
    $rel     = $entry.RelPath
    $srcFile = Join-Path $cfg.SourceDir $rel
    $rawCode = if (Test-Path -LiteralPath $srcFile) { [System.IO.File]::ReadAllText($srcFile) } else { "." }
    $bodyXml = Format-XsltTextContent $rawCode $OldPrefix

    if ($cfg.RenameFiles) {
        $tplRel = $rel.Replace($OldPrefix, $NewPrefix)
        $parts  = $tplRel.Split("\")

        if ($parts.Length -eq 1) {
            $xslOut  = Join-Path $TargetRoot "$tplRel.xsl"
            $tplName = Sanitize-XmlNCName $tplRel
            $xslBody = @"
$xslHead
<xsl:import href="exsl.xsl"/>

<xsl:template name="$tplName">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:text>$bodyXml</xsl:text>
</xsl:template>
</xsl:stylesheet>
"@
            Write-Utf8NoBom $xslOut $xslBody
            continue
        }

        $projDir = $parts[0]
        $pfx     = ($projDir -replace "^$NewPrefix\.", "") -replace "\.", ""
        $subRel  = ($parts[1..($parts.Length - 1)] -join "/")
        $outProj = $projDir.Replace($NewPrefix, '{$ApplicationName}')
        $outFile = $subRel.Replace($NewPrefix, '{$ApplicationName}')
        $outHref = "$($cfg.OutputBase)/$outProj/$outFile"
    }
    else {
        $projDir = $cfg.TargetProj
        $pfx     = $cfg.TargetProj -replace "[^a-zA-Z0-9]", ""
        $subRel  = ($rel -replace "\\", "/")
        $outHref = "$($cfg.OutputBase)/$subRel"
    }

    $winSubRel = $subRel.Replace("/", "\")
    $xslOut    = Join-Path $TargetRoot "$projDir\$winSubRel.xsl"
    $subParts  = $subRel.Split("/")
    $depth     = ("../" * $subParts.Length) + "exsl.xsl"
    $tplName   = Sanitize-XmlNCName "$pfx.$($subRel -replace '/', '.')"

    if (-not $projects.ContainsKey($projDir)) {
        $projects[$projDir] = @{
            Prefix = Sanitize-XmlNCName $pfx
            Items  = @()
        }
    }

    $projects[$projDir].Items += @{
        SubRel  = $subRel
        TplName = $tplName
        OutHref = $outHref
    }

    $xslBody = @"
$xslHead
<xsl:import href="$depth"/>

<xsl:template name="$tplName">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
<xsl:text>$bodyXml</xsl:text>
</xsl:template>
</xsl:stylesheet>
"@
    Write-Utf8NoBom $xslOut $xslBody
}

# 3. Generate 2nd-level project generate.xsl files
foreach ($projDir in $projects.Keys) {
    $info = $projects[$projDir]
    $pfx  = $info.Prefix

    $imports = ($info.Items | ForEach-Object { "<xsl:import href=`"$($_.SubRel).xsl`"/>" }) -join "`r`n"
    $docs    = ($info.Items | ForEach-Object {
@"
<exsl:document href="$($_.OutHref)" method="text" encoding="UTF-8">
<xsl:call-template name="$($_.TplName)">
	<xsl:with-param name="ApplicationID" select="`$ApplicationID"/>
	<xsl:with-param name="ApplicationName" select="`$ApplicationName"/>
</xsl:call-template>
</exsl:document>
"@
    }) -join "`r`n"

    $projGen = @"
$xslHead
<xsl:import href="../exsl.xsl"/>
$imports

<xsl:template name="Gen.$pfx">
<xsl:param name="ApplicationID"/><xsl:param name="ApplicationName"/>
$docs
</xsl:template>
</xsl:stylesheet>
"@
    Write-Utf8NoBom (Join-Path $TargetRoot "$projDir\generate.xsl") $projGen
}

# 4. Generate Root Master generate.xsl
$rootImports = ($projects.Keys | Sort-Object | ForEach-Object { "<xsl:import href=`"$_/generate.xsl`"/>" }) -join "`r`n"
$rootCalls   = ($projects.Keys | Sort-Object | ForEach-Object {
    $pfx = $projects[$_].Prefix
    "<xsl:call-template name=`"Gen.$pfx`"><xsl:with-param name=`"ApplicationID`" select=`"`$ApplicationID`"/><xsl:with-param name=`"ApplicationName`" select=`"`$ApplicationName`"/></xsl:call-template>"
}) -join "`r`n"

$masterGen = @"
$xslHead
<xsl:import href="exsl.xsl"/>
<xsl:import href="$(Sanitize-XmlNCName "$NewPrefix.sln").xsl"/>
$rootImports

<xsl:output method="text" indent="no"/>

<xsl:template match="lbDMF">
<xsl:variable name="ApplicationID" select="//lbDMF/@applicationid"/>
<xsl:variable name="OrginalApplicationName" select="//lbDMF/applications/application[@ID=`$ApplicationID]/@name"/>
<xsl:variable name="ApplicationName"><xsl:value-of select="translate(`$OrginalApplicationName, '-&gt; ', '')"/></xsl:variable>

<exsl:document href="Code/XAFProjects/{`$ApplicationName}/{`$ApplicationName}.sln" method="text" encoding="UTF-8">
<xsl:call-template name="$(Sanitize-XmlNCName "$NewPrefix.sln")">
	<xsl:with-param name="ApplicationID" select="`$ApplicationID"/>
	<xsl:with-param name="ApplicationName" select="`$ApplicationName"/>
</xsl:call-template>
</exsl:document>

$rootCalls
</xsl:template>
</xsl:stylesheet>
"@
Write-Utf8NoBom (Join-Path $TargetRoot "generate.xsl") $masterGen

Write-Host "Done! Generated $($entries.Count) pure Windows-CRLF XSL templates across $($projects.Count) project folders."
