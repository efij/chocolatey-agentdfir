# Rendered by scripts/update-choco.sh at release time.
$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# The release ships x64 and ARM64 zips; Chocolatey has one 64-bit slot, so pick
# by the machine's architecture. Each zip holds a single agentdfir.exe, which
# Chocolatey shims onto PATH from the tools directory.
$arch = $env:PROCESSOR_ARCHITEW6432
if (-not $arch) { $arch = $env:PROCESSOR_ARCHITECTURE }
if ($arch -eq 'ARM64') {
  $url = 'https://github.com/efij/AgentDFIR/releases/download/v5.8.0/agentdfir-v5.8.0-windows-arm64.zip'
  $sha = '216bc6feb9d784a0c59b402b398f3542a7994f1aaa59d3651b77aa35bff8c23a'
} else {
  $url = 'https://github.com/efij/AgentDFIR/releases/download/v5.8.0/agentdfir-v5.8.0-windows-amd64.zip'
  $sha = '29887d0555bce6145e3d94ea50629951e093f97ff6d9a57071aab2c3d8284514'
}

$packageArgs = @{
  packageName    = 'agentdfir'
  unzipLocation  = $toolsDir
  url64bit       = $url
  checksum64     = $sha
  checksumType64 = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs
