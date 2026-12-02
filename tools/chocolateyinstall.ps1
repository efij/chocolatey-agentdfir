# Rendered by scripts/update-choco.sh at release time.
$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# The release ships x64 and ARM64 zips; Chocolatey has one 64-bit slot, so pick
# by the machine's architecture. Each zip holds a single agentdfir.exe, which
# Chocolatey shims onto PATH from the tools directory.
$arch = $env:PROCESSOR_ARCHITEW6432
if (-not $arch) { $arch = $env:PROCESSOR_ARCHITECTURE }
if ($arch -eq 'ARM64') {
  $url = 'https://github.com/efij/AgentDFIR/releases/download/v5.5.0/agentdfir-v5.5.0-windows-arm64.zip'
  $sha = 'c15f8f1451829ee84c7a3996b0ee0e880d966ce60188b08c41055bd262fb76d5'
} else {
  $url = 'https://github.com/efij/AgentDFIR/releases/download/v5.5.0/agentdfir-v5.5.0-windows-amd64.zip'
  $sha = '5a60ddebb9227ff44bffecbc0de492641c1cbeca1d4fcfb64f4d329fa4b39f72'
}

$packageArgs = @{
  packageName    = 'agentdfir'
  unzipLocation  = $toolsDir
  url64bit       = $url
  checksum64     = $sha
  checksumType64 = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs
