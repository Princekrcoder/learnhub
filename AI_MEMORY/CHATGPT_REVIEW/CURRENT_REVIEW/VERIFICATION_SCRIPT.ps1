$ErrorActionPreference = 'Stop'

# Portable MAEOS Phase 01 17-Document Audit Bundle & Raw Snapshot Verifier
# Reads strictly from $PSScriptRoot (CURRENT_REVIEW/) and $PSScriptRoot\SOURCE\
# Validates:
#   1) SOURCE/.gitattributes raw-byte preservation policy presence
#   2) Raw-byte SHA-256 & byte-length of all 17 canonical snapshots against CHANGED_FILES.md ledger
#   3) Normalized text equality between snapshots and PHASE_01_AUDIT_BUNDLE.md embedded blocks
#   4) Revision metadata alignment against SOURCE/AI_MEMORY/MASTER.md, missing/duplicate/unexpected blocks
# Opens all files strictly read-only; returns non-zero on any failure.

$currentReviewRoot = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
$sourceRoot        = Join-Path $currentReviewRoot 'SOURCE'
$attrPath          = Join-Path $sourceRoot '.gitattributes'
$bundlePath        = Join-Path $currentReviewRoot 'PHASE_01_AUDIT_BUNDLE.md'
$ledgerPath        = Join-Path $currentReviewRoot 'CHANGED_FILES.md'
$masterPath        = Join-Path $sourceRoot 'AI_MEMORY\MASTER.md'

if (-not (Test-Path -LiteralPath $currentReviewRoot -PathType Container)) {
  Write-Error "FATAL: CURRENT_REVIEW directory not found at $currentReviewRoot"
  exit 2
}
if (-not (Test-Path -LiteralPath $sourceRoot -PathType Container)) {
  Write-Error "FATAL: Canonical SOURCE snapshot directory not found at $sourceRoot"
  exit 2
}
if (-not (Test-Path -LiteralPath $attrPath -PathType Leaf)) {
  Write-Error "FATAL: Snapshot byte-preservation policy missing at $attrPath"
  exit 2
}
if (-not (Test-Path -LiteralPath $bundlePath -PathType Leaf)) {
  Write-Error "FATAL: Consolidated audit bundle not found at $bundlePath"
  exit 2
}
if (-not (Test-Path -LiteralPath $ledgerPath -PathType Leaf)) {
  Write-Error "FATAL: Integrity ledger CHANGED_FILES.md not found at $ledgerPath"
  exit 2
}
if (-not (Test-Path -LiteralPath $masterPath -PathType Leaf)) {
  Write-Error "FATAL: Canonical snapshot MASTER.md not found at $masterPath"
  exit 2
}

$utf8NoThrow  = [System.Text.UTF8Encoding]::new($false, $false)
$utf8Strict   = [System.Text.UTF8Encoding]::new($false, $true)

function Read-BytesReadOnly {
  param([Parameter(Mandatory)][string]$FilePath)
  $fs = [System.IO.File]::Open($FilePath, [System.IO.FileMode]::Open, [System.IO.FileAccess]::Read, [System.IO.FileShare]::Read)
  try {
    $ms = New-Object System.IO.MemoryStream
    try {
      $fs.CopyTo($ms)
      return ,$ms.ToArray()
    } finally {
      $ms.Dispose()
    }
  } finally {
    $fs.Dispose()
  }
}

function Read-Utf8TextStrictReadOnly {
  param([Parameter(Mandatory)][string]$FilePath)
  [byte[]]$raw = Read-BytesReadOnly -FilePath $FilePath
  return $utf8Strict.GetString($raw)
}

function Get-BytesSha256Hex {
  param([Parameter(Mandatory)][byte[]]$Bytes)
  $sha = [System.Security.Cryptography.SHA256]::Create()
  try {
    $hash = $sha.ComputeHash($Bytes)
    return ([System.BitConverter]::ToString($hash)).Replace('-', '').ToLowerInvariant()
  } finally {
    $sha.Dispose()
  }
}

function Get-TextSha256Hex {
  param([Parameter(Mandatory)][string]$Text)
  $bytes = $utf8NoThrow.GetBytes($Text)
  return Get-BytesSha256Hex -Bytes $bytes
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

function Parse-LedgerRows {
  param([Parameter(Mandatory)][string]$LedgerContent)

  $rows  = @{}
  $lines = $LedgerContent -split "`r?`n"
  $rowRe = '^\|\s*(\d{2})\s*\|\s*`([^`]+)`\s*\|\s*`([^`]+)`\s*\|\s*`(\d+)`\s*\|\s*`([0-9a-f]{64})`\s*\|\s*`([^`]+)`\s*\|\s*$'
  foreach ($ln in $lines) {
    if ($ln -match $rowRe) {
      $num      = [int]$Matches[1]
      $origRel  = $Matches[2]
      $snapRel  = $Matches[3]
      $byteLen  = [int64]$Matches[4]
      $shaHex   = $Matches[5]
      $matchCol = $Matches[6]
      if ($rows.ContainsKey($origRel)) {
        throw "Duplicate ledger entry for $origRel in CHANGED_FILES.md"
      }
      $rows[$origRel] = [pscustomobject]@{
        Num      = $num
        OrigRel  = $origRel
        SnapRel  = $snapRel
        Bytes    = $byteLen
        Sha256   = $shaHex
        MatchCol = $matchCol
      }
    }
  }
  return $rows
}

$expectedDocs = @(
  @{ Num = 1;  Rel = 'AI_MEMORY/MASTER.md';                             ExpRev = 10; ExpBytes = 10768; ExpSha = '42134d95063607b2ba7774f8bbc5de17f8955d6a7b1432274254d79a1068c9e0' },
  @{ Num = 2;  Rel = 'AI_MEMORY/GLOBAL_RULES.md';                       ExpRev = 9;  ExpBytes = 29628; ExpSha = 'f20ea532ec06f04f4d0a3f6b86a328290981f1a7a633d6424067a4418fd409a9' },
  @{ Num = 3;  Rel = 'AI_MEMORY/DECISIONS.md';                          ExpRev = 6;  ExpBytes = 14507; ExpSha = 'e4fcfd72f7f3f57c44ad3b2c99191772690fafce6f26f816e94b4c443980a91f' },
  @{ Num = 4;  Rel = 'AI_MEMORY/TASK_BOARD.md';                         ExpRev = 10; ExpBytes = 13704; ExpSha = '85b26ca88c9de63fbeeee761266e325c18c0458e531c71fe8c23671380a851cc' },
  @{ Num = 5;  Rel = 'AI_MEMORY/HANDOVER.md';                           ExpRev = 10; ExpBytes = 12056; ExpSha = '01b338d45c6a2ffc2ea0154a68f8b6daef3468e7c11e36be71f4124a362fa56f' },
  @{ Num = 6;  Rel = 'AI_MEMORY/BLOCKERS.md';                           ExpRev = 6;  ExpBytes = 4522;  ExpSha = '808ee166fd08d2d3f1aafa11b35d0dce367a2d071b46384d38c2f50205e843e8' },
  @{ Num = 7;  Rel = 'AI_MEMORY/CHANGELOG.md';                          ExpRev = 10; ExpBytes = 15913; ExpSha = '82abed4b47247f5a0e4c67156e1b48e78e12ab5ddb79a644a58d2d746bd2d45c' },
  @{ Num = 8;  Rel = 'AI_MEMORY/RELEASE_STATUS.md';                     ExpRev = 10; ExpBytes = 8280;  ExpSha = '74a4f1b959385ff3cb67108eecd4910eed676a11bbc2605414337dd206429b57' },
  @{ Num = 9;  Rel = 'AI_MEMORY/ARCHITECTURE_INDEX.md';                 ExpRev = 6;  ExpBytes = 8549;  ExpSha = 'd1930dbb3d89e7c8ecd7498705fc5354d820c64a53af5c5fdadf6ae4486ff7c8' },
  @{ Num = 10; Rel = 'AI_MEMORY/INSTRUCTIONS/ANTIGRAVITY_RULES.md';     ExpRev = 5;  ExpBytes = 10434; ExpSha = '98c30062f94dd7f26d9db1e97588bef624d8ca7aaa42bc6a5d7f0e62fb84e075' },
  @{ Num = 11; Rel = 'AI_MEMORY/INSTRUCTIONS/KIRO_RULES.md';            ExpRev = 4;  ExpBytes = 8840;  ExpSha = 'd59a61cf0b6a371d2fd26913af32ac48ddba0595a9af1ac92cf32be160d13a3c' },
  @{ Num = 12; Rel = 'AI_MEMORY/TEMPLATES/PART_TEMPLATE.md';            ExpRev = 4;  ExpBytes = 7049;  ExpSha = 'ff5624c577edc37749a63764deb55b9ba157cb4577cca5ab7f0527519b43cc0d' },
  @{ Num = 13; Rel = 'AI_MEMORY/TEMPLATES/TASK_TEMPLATE.md';            ExpRev = 3;  ExpBytes = 2232;  ExpSha = '50a0276b426d36149192e8fc234cc7ac72fe472f688c63856f685f3adf0c01ff' },
  @{ Num = 14; Rel = 'AI_MEMORY/TEMPLATES/HANDOVER_TEMPLATE.md';        ExpRev = 3;  ExpBytes = 3271;  ExpSha = '8b6b431fb7e430890daa2fee17b04699d08146bb24ee06c99530a8dc362d5272' },
  @{ Num = 15; Rel = 'AI_MEMORY/TEMPLATES/BUG_REPORT_TEMPLATE.md';      ExpRev = 2;  ExpBytes = 2454;  ExpSha = 'c583407e8f61a4d7658af028337d80726367742454ff8a366b0ccb48fb4aa96a' },
  @{ Num = 16; Rel = 'AI_MEMORY/TEMPLATES/VERIFICATION_TEMPLATE.md';    ExpRev = 3;  ExpBytes = 4245;  ExpSha = 'bc168a7abe815599a7311aabf6d6992acb93544f50b4f262891c3f89740a08d4' },
  @{ Num = 17; Rel = 'UI_IMG/UI_REFERENCE_INDEX.md';                    ExpRev = 1;  ExpBytes = 7619;  ExpSha = '2cb9ce123e37e391ebe9d925dbfb6285a63364865228f858107086ee424dcf5a' }
)

$attrText   = Read-Utf8TextStrictReadOnly -FilePath $attrPath
$bundleRaw  = Read-Utf8TextStrictReadOnly -FilePath $bundlePath
$ledgerRaw  = Read-Utf8TextStrictReadOnly -FilePath $ledgerPath
$masterRaw  = Read-Utf8TextStrictReadOnly -FilePath $masterPath

$attrValid = ($attrText -match '(?m)^\*\s+-text\s*$')
$ledgerMap = Parse-LedgerRows -LedgerContent $ledgerRaw
$extractedBlocks = Parse-Section4EmbeddedBlocks -BundleContent $bundleRaw

$pathCounts = @{}
$numCounts  = @{}
foreach ($b in $extractedBlocks) {
  if (-not $pathCounts.ContainsKey($b.Path)) { $pathCounts[$b.Path] = 0 }
  $pathCounts[$b.Path]++
  if (-not $numCounts.ContainsKey($b.Num)) { $numCounts[$b.Num] = 0 }
  $numCounts[$b.Num]++
}

$expectedPathSet  = @($expectedDocs | ForEach-Object { $_.Rel })
$unexpectedBlocks = @($extractedBlocks | Where-Object { $_.Path -notin $expectedPathSet })

$missingCount        = 0
$duplicateCount      = 0
$unexpectedCount     = 0
$numMismatchCount    = 0
$staleRevCount       = 0
$rawBytePassCount    = 0
$rawByteFailCount    = 0
$normTextPassCount   = 0
$normTextFailCount   = 0
$ledgerMismatchCount = 0
$passCount           = 0
$failCount           = 0

Write-Output "=== PORTABLE RAW-BYTE & NORMALIZED BUNDLE INTEGRITY VERIFICATION ==="
Write-Output ("ScriptDir           : {0}" -f $currentReviewRoot)
Write-Output ("SourceSnapshotRoot  : {0} (immutable review snapshots)" -f $sourceRoot)
Write-Output ("GitAttributesPolicy : {0} (ActiveMinusText={1})" -f $attrPath, $attrValid)
Write-Output ("LedgerPath          : {0} (Entries={1})" -f $ledgerPath, $ledgerMap.Keys.Count)
Write-Output ("BundlePath          : {0}" -f $bundlePath)
Write-Output ("MasterSnapshotPath  : {0}" -f $masterPath)
Write-Output ("FenceBoundaryRule   : Opening ^~~~~~~markdown$ .. Closing ^~~~~~~$ with single final EOL removed at fence boundary")
Write-Output ("EmbeddedBlockCount  : {0} (Unique Paths: {1}, Unexpected Blocks: {2})" -f $extractedBlocks.Count, $pathCounts.Keys.Count, $unexpectedBlocks.Count)
Write-Output ""

if (-not $attrValid) {
  Write-Output "[FAIL] SOURCE/.gitattributes does not declare '* -text'"
  $failCount++
}

if ($ledgerMap.Keys.Count -ne 17) {
  Write-Output ("[FAIL] CHANGED_FILES.md ledger row count mismatch (found {0}, expected 17)" -f $ledgerMap.Keys.Count)
  $ledgerMismatchCount++
  $failCount++
}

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
    $rawByteFailCount++
    $normTextFailCount++
    $failCount++
    continue
  }

  # 1. Verify ledger entry integrity
  $ledgerOk = $false
  $ledgerSha = '<MISSING>'
  $ledgerBytes = -1
  if ($ledgerMap.ContainsKey($doc.Rel)) {
    $lr = $ledgerMap[$doc.Rel]
    $expectedSnapRel = "AI_MEMORY/CHATGPT_REVIEW/CURRENT_REVIEW/SOURCE/$($doc.Rel)"
    $ledgerSha   = $lr.Sha256
    $ledgerBytes = $lr.Bytes
    $ledgerOk    = ($lr.Num -eq $doc.Num) -and ($lr.SnapRel -eq $expectedSnapRel) -and ($lr.Bytes -eq $doc.ExpBytes) -and ($lr.Sha256 -eq $doc.ExpSha) -and ($lr.MatchCol -eq 'True')
    if (-not $ledgerOk) { $ledgerMismatchCount++ }
  } else {
    $ledgerMismatchCount++
  }

  # 2. Verify raw bytes against ledger full 64-char SHA-256 and exact byte length
  [byte[]]$rawBytes = Read-BytesReadOnly -FilePath $diskPath
  $hasUtf8Bom       = ($rawBytes.Length -ge 3 -and $rawBytes[0] -eq 0xEF -and $rawBytes[1] -eq 0xBB -and $rawBytes[2] -eq 0xBF)
  $snapshotRawSha   = Get-BytesSha256Hex -Bytes $rawBytes
  $rawByteEqual     = (-not $hasUtf8Bom) -and ($rawBytes.Length -eq $doc.ExpBytes) -and ($snapshotRawSha -eq $doc.ExpSha) -and $ledgerOk -and ($snapshotRawSha -eq $ledgerSha)
  if ($rawByteEqual) { $rawBytePassCount++ } else { $rawByteFailCount++ }

  # 3. Verify embedded block presence, numbering, normalized text equality & revisions
  $matchingBlocks = @($extractedBlocks | Where-Object { $_.Path -eq $doc.Rel })
  if ($matchingBlocks.Count -eq 0) {
    Write-Output ("[FAIL] #{0:D2} {1} | Missing embedded block in bundle Section 4 | RawByteEqual={2}" -f $doc.Num, $doc.Rel, $rawByteEqual)
    $missingCount++
    $normTextFailCount++
    $failCount++
    continue
  }
  if ($matchingBlocks.Count -gt 1) {
    Write-Output ("[FAIL] #{0:D2} {1} | Duplicate embedded blocks detected ({2} occurrences) | RawByteEqual={3}" -f $doc.Num, $doc.Rel, $matchingBlocks.Count, $rawByteEqual)
    $duplicateCount += ($matchingBlocks.Count - 1)
    $normTextFailCount++
    $failCount++
    continue
  }

  $block = $matchingBlocks[0]
  $numOk = ($block.Num -eq $doc.Num) -and ($numCounts[$block.Num] -eq 1)
  if ($block.Num -ne $doc.Num) { $numMismatchCount++ }
  if ($numCounts[$block.Num] -gt 1) { $duplicateCount++ }

  $diskText         = $utf8Strict.GetString($rawBytes)
  $trailingKind     = ''
  $diskNoFinalEol   = Strip-SingleFinalNewline -Text $diskText -TrailingKind ([ref]$trailingKind)
  $diskCanon        = $diskNoFinalEol.Replace("`r`n", "`n")
  $bundleCanon      = $block.Content.Replace("`r`n", "`n")
  $diskCanonSha256  = Get-TextSha256Hex -Text $diskCanon
  $bundleCanonSha256 = Get-TextSha256Hex -Text $bundleCanon

  $normTextEqual = [string]::Equals($diskCanon, $bundleCanon, [System.StringComparison]::Ordinal) -and ($diskCanonSha256 -eq $bundleCanonSha256)
  if ($normTextEqual) { $normTextPassCount++ } else { $normTextFailCount++ }

  $diskRevM   = [regex]::Match($diskCanon,   '(?m)^>\s*\*\*Revision\*\*:\s*`(\d+)`')
  $bundleRevM = [regex]::Match($bundleCanon, '(?m)^>\s*\*\*Revision\*\*:\s*`(\d+)`')
  $masterRevM = [regex]::Match($masterRaw,   [regex]::Escape($doc.Rel) + '`\s*\|[^|]+\|\s*`(\d+)`')

  $diskRev   = if ($diskRevM.Success)   { [int]$diskRevM.Groups[1].Value }   else { -1 }
  $bundleRev = if ($bundleRevM.Success) { [int]$bundleRevM.Groups[1].Value } else { -1 }
  $masterRev = if ($masterRevM.Success) { [int]$masterRevM.Groups[1].Value } else { -1 }

  $revMatch = ($diskRev -eq $doc.ExpRev) -and ($bundleRev -eq $doc.ExpRev) -and ($masterRev -eq $doc.ExpRev)
  if (-not $revMatch) { $staleRevCount++ }

  $docPass = $attrValid -and $ledgerOk -and $rawByteEqual -and $numOk -and $normTextEqual -and $revMatch
  if ($docPass) {
    $passCount++
    Write-Output ("[PASS] #{0:D2} {1}" -f $doc.Num, $doc.Rel)
  } else {
    $failCount++
    Write-Output ("[FAIL] #{0:D2} {1}" -f $doc.Num, $doc.Rel)
  }
  Write-Output ("       RawByteEqual={0} (Bytes={1}/{2}, LedgerOK={3}, BOM={4}) | NormTextEqual={5} (TrailingEOL={6}) | RevMatch={7} (Snap={8} Bundle={9} MASTER={10} Exp={11})" -f $rawByteEqual, $rawBytes.Length, $doc.ExpBytes, $ledgerOk, $hasUtf8Bom, $normTextEqual, $trailingKind, $revMatch, $diskRev, $bundleRev, $masterRev, $doc.ExpRev)
  Write-Output ("       ExpectedLedgerSHA256 : {0}" -f $ledgerSha)
  Write-Output ("       SnapshotRawSHA256    : {0}" -f $snapshotRawSha)
  Write-Output ("       SnapshotNormSHA256   : {0}" -f $diskCanonSha256)
  Write-Output ("       BundleNormSHA256     : {0}" -f $bundleCanonSha256)
}

Write-Output ""
Write-Output ("Summary: Pass={0} | Fail={1} | RawBytePass={2} | RawByteFail={3} | NormTextPass={4} | NormTextFail={5} | Missing={6} | Duplicates={7} | Unexpected={8} | NumMismatches={9} | StaleRevisions={10} | LedgerMismatches={11}" -f $passCount, $failCount, $rawBytePassCount, $rawByteFailCount, $normTextPassCount, $normTextFailCount, $missingCount, $duplicateCount, $unexpectedCount, $numMismatchCount, $staleRevCount, $ledgerMismatchCount)

if ($passCount -eq 17 -and $failCount -eq 0 -and $rawBytePassCount -eq 17 -and $rawByteFailCount -eq 0 -and $normTextPassCount -eq 17 -and $normTextFailCount -eq 0 -and $missingCount -eq 0 -and $duplicateCount -eq 0 -and $unexpectedCount -eq 0 -and $numMismatchCount -eq 0 -and $staleRevCount -eq 0 -and $ledgerMismatchCount -eq 0 -and $extractedBlocks.Count -eq 17 -and $attrValid) {
  Write-Output "17/17 RAW & NORMALIZED EXACT MATCH"
  exit 0
} else {
  Write-Output "VERIFICATION FAILED: Pass=$passCount/17 RawPass=$rawBytePassCount/17 NormPass=$normTextPassCount/17"
  exit 1
}
