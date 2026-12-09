<#
.SYNOPSIS
  Builds a MOCO plugin package (ZIP) for Microsoft 365 Copilot Cowork from the template.

.DESCRIPTION
  Reads your settings from a config file, fills in the template and writes an
  upload-ready ZIP to .\dist. On the first run an app ID is generated and saved
  back to the config file: keep it, because every later update of the same
  plugin must use the same app ID.

.EXAMPLE
  ./build.ps1                          # uses ./config.json
  ./build.ps1 -Config ./config-lab.json
#>
[CmdletBinding()]
param(
  [string]$Config = (Join-Path $PSScriptRoot 'config.json')
)
$ErrorActionPreference = 'Stop'
$templateDir = Join-Path $PSScriptRoot 'template'
$distDir     = Join-Path $PSScriptRoot 'dist'

if (-not (Test-Path $Config)) {
  Copy-Item (Join-Path $PSScriptRoot 'config.example.json') $Config
  Write-Host "Created $Config from config.example.json. Fill in your values and run the script again." -ForegroundColor Yellow
  exit 1
}

$cfg = Get-Content $Config -Raw -Encoding UTF8 | ConvertFrom-Json

# --- validate -----------------------------------------------------------------
$errors = @()
$required = 'account','company','publisher','nameShort','nameFull','version','websiteUrl','privacyUrl','termsUrl'
foreach ($k in $required) {
  if (-not $cfg.$k -or "$($cfg.$k)" -match '^<.*>$') { $errors += "'$k' is missing or still a placeholder" }
}
if ($cfg.account -and $cfg.account -notmatch '^[a-z0-9][a-z0-9-]*$') {
  $errors += "'account' must be only the subdomain, e.g. 'mycompany' for mycompany.mocoapp.com"
}
if ($cfg.version -and $cfg.version -notmatch '^\d+\.\d+\.\d+$') { $errors += "'version' must look like 1.0.0" }
foreach ($k in 'websiteUrl','privacyUrl','termsUrl') {
  if ($cfg.$k -and $cfg.$k -notmatch '^https://') { $errors += "'$k' must start with https://" }
}
if ($cfg.nameShort -and $cfg.nameShort.Length -gt 30) { $errors += "'nameShort' must be 30 characters or less" }
if ($cfg.nameFull  -and $cfg.nameFull.Length  -gt 100) { $errors += "'nameFull' must be 100 characters or less" }
if ($errors) { $errors | ForEach-Object { Write-Host "  - $_" -ForegroundColor Red }; throw "Config is not valid: $Config" }

# --- app ID: generate once, then keep -----------------------------------------
$guid = [guid]::Empty
if (-not $cfg.appId) {
  $cfg | Add-Member -NotePropertyName appId -NotePropertyValue ([guid]::NewGuid().ToString()) -Force
  $cfg | ConvertTo-Json | Set-Content $Config -Encoding UTF8
  Write-Host "Generated app ID $($cfg.appId) and saved it to $Config. Keep it for all future updates." -ForegroundColor Yellow
} elseif (-not [guid]::TryParse($cfg.appId, [ref]$guid)) {
  throw "'appId' in $Config is not a valid GUID"
}

$values = [ordered]@{
  '{{ACCOUNT}}'     = $cfg.account
  '{{APP_ID}}'      = $cfg.appId
  '{{COMPANY}}'     = $cfg.company
  '{{PUBLISHER}}'   = $cfg.publisher
  '{{NAME_SHORT}}'  = $cfg.nameShort
  '{{NAME_FULL}}'   = $cfg.nameFull
  '{{VERSION}}'     = $cfg.version
  '{{WEBSITE_URL}}' = $cfg.websiteUrl
  '{{PRIVACY_URL}}' = $cfg.privacyUrl
  '{{TERMS_URL}}'   = $cfg.termsUrl
}

function Expand-Template([string]$text, [switch]$Json) {
  foreach ($k in $values.Keys) {
    $v = [string]$values[$k]
    if ($Json) { $v = $v.Replace('\', '\\').Replace('"', '\"') }   # escape for JSON strings
    $text = $text.Replace($k, $v)
  }
  if ($text -match '\{\{[A-Z_]+\}\}') { throw "Unreplaced placeholder: $($Matches[0])" }
  return $text
}

# --- build into a staging folder ----------------------------------------------
$stage = Join-Path ([IO.Path]::GetTempPath()) ("moco-plugin-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path (Join-Path $stage 'skills/moco-auswertungen') -Force | Out-Null
$utf8 = New-Object System.Text.UTF8Encoding($false)
try {
  $manifest = Expand-Template ([IO.File]::ReadAllText((Join-Path $templateDir 'manifest.json'), $utf8)) -Json
  $null = $manifest | ConvertFrom-Json   # fails if the result is not valid JSON
  [IO.File]::WriteAllText((Join-Path $stage 'manifest.json'), $manifest, $utf8)

  $skill = Expand-Template ([IO.File]::ReadAllText((Join-Path $templateDir 'skills/moco-auswertungen/SKILL.md'), $utf8))
  [IO.File]::WriteAllText((Join-Path $stage 'skills/moco-auswertungen/SKILL.md'), $skill, $utf8)

  $iconDir = if ($cfg.iconDir) { $cfg.iconDir } else { Join-Path $templateDir 'icons' }
  if (-not [IO.Path]::IsPathRooted($iconDir)) { $iconDir = Join-Path (Split-Path $Config -Parent) $iconDir }
  foreach ($icon in 'color.png','outline.png') {
    $src = Join-Path $iconDir $icon
    if (-not (Test-Path $src)) { throw "Icon not found: $src" }
    Copy-Item $src (Join-Path $stage $icon)
  }

  New-Item -ItemType Directory -Path $distDir -Force | Out-Null
  $zip = Join-Path $distDir ("MOCO-Cowork-Plugin-{0}-{1}.zip" -f $cfg.account, $cfg.version)
  if (Test-Path $zip) { Remove-Item $zip -Force }
  # Build the ZIP entry by entry so paths always use "/" (Windows PowerShell 5.1 would write "\")
  Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
  $archive = [IO.Compression.ZipFile]::Open($zip, [IO.Compression.ZipArchiveMode]::Create)
  try {
    $root = (Resolve-Path $stage).Path.TrimEnd('\', '/')
    foreach ($file in Get-ChildItem $stage -Recurse -File) {
      $entry = $file.FullName.Substring($root.Length + 1).Replace('\', '/')
      [void][IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $file.FullName, $entry, [IO.Compression.CompressionLevel]::Optimal)
    }
  } finally { $archive.Dispose() }
} finally {
  Remove-Item $stage -Recurse -Force -ErrorAction SilentlyContinue
}

Write-Host ""
Write-Host "Built $zip" -ForegroundColor Green
Write-Host "  Name:      $($cfg.nameShort)  (version $($cfg.version))"
Write-Host "  MOCO:      https://$($cfg.account).mocoapp.com/mcp"
Write-Host "  App ID:    $($cfg.appId)"
Write-Host "Upload it in the Microsoft 365 admin center (Copilot > Agents > Upload custom app)."
Write-Host "For an update: raise 'version' in the config and keep the same app ID."
