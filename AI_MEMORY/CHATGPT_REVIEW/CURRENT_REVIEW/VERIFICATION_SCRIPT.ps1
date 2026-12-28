$ErrorActionPreference = 'Stop'

# Portable MAEOS Phase 01 17-Document Audit Bundle Verifier
# Reads strictly from $PSScriptRoot (CURRENT_REVIEW/) and $PSScriptRoot\SOURCE\
# Performs read-only verification; does not modify source snapshots or audit bundle.

$currentReviewRoot = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
$sourceRoot        = Join-Path $currentReviewRoot 'SOURCE'
$bundlePath        = Join-Path $currentReviewRoot 'PHASE_01_AUDIT_BUNDLE.md'
$masterPath        = Join-Path $sourceRoot 'AI_MEMORY\MASTER.md'

if (-not (Test-Path -LiteralPath $currentReviewRoot -PathType Container)) {
  Write-Error "FATAL: CURRENT_REVIEW directory not found at $currentReviewRoot"
  exit 2
}
if (-not (Test-Path -LiteralPath $sourceRoot -PathType Container)) {
  Write-Error "FATAL: Canonical SOURCE snapshot directory not found at $sourceRoot"
  exit 2
}
if (-not (Test-Path -LiteralPath $bundlePath -PathType Leaf)) {
  Write-Error "FATAL: Consolidated audit bundle not found at $bundlePath"
  exit 2
}
if (-not (Test-Path -LiteralPath $masterPath -PathType Leaf)) {
  Write-Error "FATAL: Canonical snapshot MASTER.md not found at $masterPath"
  exit 2
}

$utf8   = [System.Text.UTF8Encoding]::new($false)
$sha256 = [System.Security.Cryptography.SHA256]::Create()

function Read-Utf8ReadOnly {
  param([Parameter(Mandatory)][string]$FilePath)
  $fs = [System.IO.File]::Open($FilePath, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::Read)
  try {
    $sr = [System.IO.StreamReader]::new($fs, $utf8, $true)
    try {
      return $sr.ReadToEnd()
    } finally {
      $sr.Dispose()
    }
  } finally {
    $fs.Dispose()
  }
}

function Get-FullSha256Hex {
  param([Parameter(Mandatory)][string]$Text)
  $bytes = $utf8.GetBytes($Text)
  $hash  = $sha256.ComputeHash($bytes)
  return ([System.BitConverter]::ToString($hash)).Replace('-', '').ToLowerInvariant()
}

function Strip-SingleFinalNewline {
  param(
    [Parameter(Mandatory)][string]$Text,
    [ref]$TrailingKind
  )
  if ($Text.EndsWith("`r`n")) {
    $TrailingKind.Value = 'CRLF'
    return $Text.Substring(0, $Text.Length - 2)
  }
  if ($Text.EndsWith("`n")) {
    $TrailingKind.Value = 'LF'
    return $Text.Substring(0, $Text.Length - 1)
  }
  $TrailingKind.Value = 'NONE'
  return $Text
}

function Parse-Section4EmbeddedBlocks {
  param([Parameter(Mandatory)][string]$BundleContent)

  $sec4Marker = '## 4. Complete Current Contents of Requested Documents (Verbatim)'
  $sec4Index  = $BundleContent.IndexOf($sec4Marker, [System.StringComparison]::Ordinal)
  if ($sec4Index -lt 0) {
    throw "Missing Section 4 marker: $sec4Marker"
  }

  $sec4Text = $BundleContent.Substring($sec4Index)
  $lines    = $sec4Text -split "`r?`n"

  $blocks       = New-Object System.Collections.Generic.List[object]
  $i            = 0
  $headingRegex = '^####\s+(\d+)\.\s+`([^`]+)`\s*$'

  while ($i -lt $lines.Count) {
    $line = $lines[$i]
    if ($line -match $headingRegex) {
      $num  = [int]$Matches[1]
      $path = $Matches[2]
      $j    = $i + 1
      while ($j -lt $lines.Count -and [string]::IsNullOrWhiteSpace($lines[$j])) {
        $j++
      }
      if ($j -ge $lines.Count -or $lines[$j] -notmatch '^~~~~~~markdown\s*$') {
        throw "Malformed fence start after heading #$num ($path) at Section 4 relative line $j"
      }
      $j++
      $contentLines = New-Object System.Collections.Generic.List[string]
      $closed = $false
      while ($j -lt $lines.Count) {
        if ($lines[$j] -match '^~~~~~~\s*$') {
          $closed = $true
          break
        }
        $contentLines.Add($lines[$j])
        $j++
      }
      if (-not $closed) {
        throw "Unclosed ~~~~~~markdown fence for heading #$num ($path)"
      }
      $blocks.Add([pscustomobject]@{
        Num     = $num
        Path    = $path
        Content = ($contentLines -join "`n")
      })
      $i = $j + 1
      continue
    }
    $i++
  }
  return $blocks
}

$bundleRaw = Read-Utf8ReadOnly -FilePath $bundlePath
$masterRaw = Read-Utf8ReadOnly -FilePath $masterPath

$expectedDocs = @(
  @{ Num = 1;  Rel = 'AI_MEMORY/MASTER.md'; ExpRev = 10 },
  @{ Num = 2;  Rel = 'AI_MEMORY/GLOBAL_RULES.md'; ExpRev = 9 },
  @{ Num = 3;  Rel = 'AI_MEMORY/DECISIONS.md'; ExpRev = 6 },
  @{ Num = 4;  Rel = 'AI_MEMORY/TASK_BOARD.md'; ExpRev = 10 },
  @{ Num = 5;  Rel = 'AI_MEMORY/HANDOVER.md'; ExpRev = 10 },
  @{ Num = 6;  Rel = 'AI_MEMORY/BLOCKERS.md'; ExpRev = 6 },
  @{ Num = 7;  Rel = 'AI_MEMORY/CHANGELOG.md'; ExpRev = 10 },
  @{ Num = 8;  Rel = 'AI_MEMORY/RELEASE_STATUS.md'; ExpRev = 10 },
  @{ Num = 9;  Rel = 'AI_MEMORY/ARCHITECTURE_INDEX.md'; ExpRev = 6 },
  @{ Num = 10; Rel = 'AI_MEMORY/INSTRUCTIONS/ANTIGRAVITY_RULES.md'; ExpRev = 5 },
  @{ Num = 11; Rel = 'AI_MEMORY/INSTRUCTIONS/KIRO_RULES.md'; ExpRev = 4 },
  @{ Num = 12; Rel = 'AI_MEMORY/TEMPLATES/PART_TEMPLATE.md'; ExpRev = 4 },
  @{ Num = 13; Rel = 'AI_MEMORY/TEMPLATES/TASK_TEMPLATE.md'; ExpRev = 3 },
  @{ Num = 14; Rel = 'AI_MEMORY/TEMPLATES/HANDOVER_TEMPLATE.md'; ExpRev = 3 },
  @{ Num = 15; Rel = 'AI_MEMORY/TEMPLATES/BUG_REPORT_TEMPLATE.md'; ExpRev = 2 },
  @{ Num = 16; Rel = 'AI_MEMORY/TEMPLATES/VERIFICATION_TEMPLATE.md'; ExpRev = 3 },
  @{ Num = 17; Rel = 'UI_IMG/UI_REFERENCE_INDEX.md'; ExpRev = 1 }
)

$extractedBlocks = Parse-Section4EmbeddedBlocks -BundleContent $bundleRaw
$pathCounts      = @{}
$numCounts       = @{}
foreach ($b in $extractedBlocks) {
  if (-not $pathCounts.ContainsKey($b.Path)) { $pathCounts[$b.Path] = 0 }
  $pathCounts[$b.Path]++
  if (-not $numCounts.ContainsKey($b.Num)) { $numCounts[$b.Num] = 0 }
  $numCounts[$b.Num]++
}

$expectedPathSet  = @($expectedDocs | ForEach-Object { $_.Rel })
$unexpectedBlocks = @($extractedBlocks | Where-Object { $_.Path -notin $expectedPathSet })

$missingCount    = 0
$duplicateCount  = 0
$unexpectedCount = 0
$staleRevCount   = 0
$mismatchCount   = 0
$passCount       = 0
$failCount       = 0

Write-Output "=== PORTABLE 17-DOCUMENT BUNDLE INTEGRITY VERIFICATION ==="
Write-Output ("ScriptDir          : {0}" -f $currentReviewRoot)
Write-Output ("SourceSnapshotRoot : {0} (immutable review snapshots)" -f $sourceRoot)
Write-Output ("BundlePath         : {0}" -f $bundlePath)
Write-Output ("MasterSnapshotPath : {0}" -f $masterPath)
Write-Output ("FenceBoundaryRule  : Opening ^~~~~~~markdown$ .. Closing ^~~~~~~$ with single final EOL removed at fence boundary")
Write-Output ("EmbeddedBlockCount : {0} (Unique Paths: {1}, Unexpected Blocks: {2})" -f $extractedBlocks.Count, $pathCounts.Keys.Count, $unexpectedBlocks.Count)
Write-Output ""

if ($unexpectedBlocks.Count -gt 0) {
  foreach ($ub in $unexpectedBlocks) {
    Write-Output ("[FAIL] Unexpected embedded block: #{0} {1}" -f $ub.Num, $ub.Path)
    $unexpectedCount++
    $failCount++
  }
}

foreach ($doc in $expectedDocs) {
  $diskPath = Join-Path $sourceRoot ($doc.Rel.Replace('/', '\'))
  if (-not (Test-Path -LiteralPath $diskPath -PathType Leaf)) {
    Write-Output ("[FAIL] #{0:D2} {1} | Missing immutable snapshot source file at {2}" -f $doc.Num, $doc.Rel, $diskPath)
    $missingCount++
    $failCount++
    continue
  }

  $matchingBlocks = @($extractedBlocks | Where-Object { $_.Path -eq $doc.Rel })
  if ($matchingBlocks.Count -eq 0) {
    Write-Output ("[FAIL] #{0:D2} {1} | Missing embedded block in bundle Section 4" -f $doc.Num, $doc.Rel)
    $missingCount++
    $failCount++
    continue
  }
  if ($matchingBlocks.Count -gt 1) {
    Write-Output ("[FAIL] #{0:D2} {1} | Duplicate embedded blocks detected ({2} occurrences)" -f $doc.Num, $doc.Rel, $matchingBlocks.Count)
    $duplicateCount += ($matchingBlocks.Count - 1)
    $failCount++
    continue
  }

  $block = $matchingBlocks[0]
  if ($block.Num -ne $doc.Num) {
    Write-Output ("[FAIL] #{0:D2} {1} | Heading number mismatch (found #{2})" -f $doc.Num, $doc.Rel, $block.Num)
    $mismatchCount++
    $failCount++
    continue
  }
  if ($numCounts[$block.Num] -gt 1) {
    Write-Output ("[FAIL] #{0:D2} {1} | Duplicate heading number #{2} ({3} occurrences)" -f $doc.Num, $doc.Rel, $block.Num, $numCounts[$block.Num])
    $duplicateCount++
    $failCount++
    continue
  }

  $diskRaw        = Read-Utf8ReadOnly -FilePath $diskPath
  $trailingKind   = ''
  $diskNoFinalEol = Strip-SingleFinalNewline -Text $diskRaw -TrailingKind ([ref]$trailingKind)
  $diskCanon      = $diskNoFinalEol.Replace("`r`n", "`n")
  $bundleCanon    = $block.Content.Replace("`r`n", "`n")

  $diskFullRawSha256  = Get-FullSha256Hex -Text $diskRaw
  $diskCanonSha256    = Get-FullSha256Hex -Text $diskCanon
  $bundleCanonSha256  = Get-FullSha256Hex -Text $bundleCanon

  $contentExact = [string]::Equals($diskCanon, $bundleCanon, [System.StringComparison]::Ordinal)

  $diskRevM   = [regex]::Match($diskCanon,   '(?m)^>\s*\*\*Revision\*\*:\s*`(\d+)`')
  $bundleRevM = [regex]::Match($bundleCanon, '(?m)^>\s*\*\*Revision\*\*:\s*`(\d+)`')
  $masterRevM = [regex]::Match($masterRaw,   [regex]::Escape($doc.Rel) + '`\s*\|[^|]+\|\s*`(\d+)`')

  $diskRev   = if ($diskRevM.Success)   { [int]$diskRevM.Groups[1].Value }   else { -1 }
  $bundleRev = if ($bundleRevM.Success) { [int]$bundleRevM.Groups[1].Value } else { -1 }
  $masterRev = if ($masterRevM.Success) { [int]$masterRevM.Groups[1].Value } else { -1 }

  $revMatch = ($diskRev -eq $doc.ExpRev) -and ($bundleRev -eq $doc.ExpRev) -and ($masterRev -eq $doc.ExpRev)
  if (-not $revMatch)     { $staleRevCount++ }
  if (-not $contentExact) { $mismatchCount++ }

  $docPass = $contentExact -and $revMatch -and ($diskCanonSha256 -eq $bundleCanonSha256)
  if ($docPass) {
    $passCount++
    Write-Output ("[PASS] #{0:D2} {1}" -f $doc.Num, $doc.Rel)
    Write-Output ("       Rev: Snapshot={0} Bundle={1} SnapshotMASTER={2} Expected={3} | TrailingEOL={4} | CanonExact={5}" -f $diskRev, $bundleRev, $masterRev, $doc.ExpRev, $trailingKind, $contentExact)
    Write-Output ("       SnapshotFileSHA256 : {0}" -f $diskFullRawSha256)
    Write-Output ("       SnapshotCanonSHA256: {0}" -f $diskCanonSha256)
    Write-Output ("       BundleCanonSHA256  : {0}" -f $bundleCanonSha256)
  } else {
    $failCount++
    Write-Output ("[FAIL] #{0:D2} {1}" -f $doc.Num, $doc.Rel)
    Write-Output ("       RevMatch={0} (Snapshot={1} Bundle={2} SnapshotMASTER={3} Expected={4}) | CanonExact={5}" -f $revMatch, $diskRev, $bundleRev, $masterRev, $doc.ExpRev, $contentExact)
    Write-Output ("       SnapshotFileSHA256 : {0}" -f $diskFullRawSha256)
    Write-Output ("       SnapshotCanonSHA256: {0}" -f $diskCanonSha256)
    Write-Output ("       BundleCanonSHA256  : {0}" -f $bundleCanonSha256)
  }
}

Write-Output ""
Write-Output ("Summary: Pass={0} | Fail={1} | Missing={2} | Duplicates={3} | Unexpected={4} | StaleRevisions={5} | ContentMismatches={6}" -f $passCount, $failCount, $missingCount, $duplicateCount, $unexpectedCount, $staleRevCount, $mismatchCount)

if ($passCount -eq 17 -and $failCount -eq 0 -and $missingCount -eq 0 -and $duplicateCount -eq 0 -and $unexpectedCount -eq 0 -and $staleRevCount -eq 0 -and $mismatchCount -eq 0 -and $extractedBlocks.Count -eq 17) {
  Write-Output "17/17 EXACT MATCH"
  exit 0
} else {
  Write-Output "VERIFICATION FAILED: $passCount/17 MATCHED"
  exit 1
}
