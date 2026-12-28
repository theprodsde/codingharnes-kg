# Checks the harness manifest against every place that repeats harness names and
# paths: both installers, both uninstallers, the README table, and the
# installation guide table. The manifest is the single source of truth.
$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$manifest = Join-Path $root "harnesses.txt"
if (-not (Test-Path -LiteralPath $manifest)) { throw "Missing harness manifest: $manifest" }

$failures = New-Object System.Collections.Generic.List[string]
function Add-Failure([string]$Message) {
  $failures.Add($Message) | Out-Null
  Write-Host "FAIL: $Message"
}

$bashNames = ((Select-String -LiteralPath (Join-Path $root "skill-install.sh"), (Join-Path $root "skill-uninstall.sh") -Pattern '^HARNESS_NAMES=').Line) -join "`n"
$validateSets = ((Select-String -LiteralPath (Join-Path $root "skill-install.ps1"), (Join-Path $root "skill-uninstall.ps1") -Pattern 'ValidateSet\(').Line) -join "`n"
$readme = Get-Content -LiteralPath (Join-Path $root "README.md")
$installDoc = Get-Content -LiteralPath (Join-Path $root "docs\installation.md")

$count = 0
foreach ($line in (Get-Content -LiteralPath $manifest)) {
  if ($line.Trim() -eq "" -or $line -match '^\s*#') { continue }
  $fields = $line -split '\|'
  if ($fields.Count -lt 5) { Add-Failure "Malformed manifest row: $line"; continue }

  $id = $fields[0]; $display = $fields[1]; $project = $fields[2]
  $global = $fields[3]; $globalDoc = $fields[4]
  $aliases = if ($fields.Count -ge 6) { $fields[5] } else { "" }
  $count++

  $names = @($id) + @($aliases -split ',' | Where-Object { $_.Trim() -ne "" })
  foreach ($name in $names) {
    $escaped = [regex]::Escape($name.Trim())
    if ($bashNames -notmatch "[ `"]$escaped[ `"]") { Add-Failure "Bash scripts do not accept harness '$name'" }
    if ($validateSets -notmatch "`"$escaped`"") { Add-Failure "PowerShell scripts do not accept harness '$name'" }
  }

  $row = @($readme | Where-Object { $_.Contains("| $display |") })
  if ($row.Count -eq 0) {
    Add-Failure "README has no table row for harness '$display'"
  } else {
    if (-not ($row -join "`n").Contains($project)) { Add-Failure "README row for '$display' is missing project path '$project'" }
    if (-not ($row -join "`n").Contains($global)) { Add-Failure "README row for '$display' is missing user-level path '$global'" }
  }

  $docRow = @($installDoc | Where-Object { $_.Contains("| $display |") })
  if ($docRow.Count -eq 0) {
    Add-Failure "docs/installation.md has no table row for harness '$display'"
  } elseif (-not ($docRow -join "`n").Contains($globalDoc)) {
    Add-Failure "docs/installation.md row for '$display' is missing global path '$globalDoc'"
  }
}

if ($count -le 0) { Add-Failure "harness manifest contains no harness rows" }

$words = @{ 10 = "ten"; 11 = "eleven"; 12 = "twelve"; 13 = "thirteen"; 14 = "fourteen" }
if (-not $words.ContainsKey($count)) {
  Add-Failure "no number word mapped for $count harnesses; extend this test"
} else {
  $word = $words[$count]
  foreach ($pair in @(@("README.md", $readme), @("docs/installation.md", $installDoc))) {
    if (-not (($pair[1] -join "`n").Contains("$word harnesses"))) {
      Add-Failure "$($pair[0]) does not say '$word harnesses' for the $count harnesses in the manifest"
    }
  }
}

if ($failures.Count -ne 0) {
  throw "Harness manifest checks failed: $($failures.Count)"
}
Write-Host "Harness manifest checks passed ($count harnesses)."
