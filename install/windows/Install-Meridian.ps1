$ErrorActionPreference = "Stop"
param([string]$Url)
if (-not $Url) { $Url = Read-Host "Paste the published Meridian link" }
if ($Url -notmatch '^https?://\S+$') { throw "Need an http or https link with no spaces." }
$shell = New-Object -ComObject WScript.Shell
$places = @(
  [Environment]::GetFolderPath("Desktop"),
  [Environment]::GetFolderPath("Programs")
)
foreach ($dir in $places) {
  New-Item -ItemType Directory -Force -Path $dir | Out-Null
  $path = Join-Path $dir "Meridian.url"
  Set-Content -Path $path -Encoding ASCII -Value "[InternetShortcut]`r`nURL=$Url`r`n"
}
Write-Host "Meridian is on the Desktop and in the Start menu."
