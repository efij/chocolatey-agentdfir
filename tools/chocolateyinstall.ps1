# Rendered by scripts/update-choco.sh at release time.
$ErrorActionPreference = 'Stop'
$toolsDir = Split-Path -Parent $MyInvocation.MyCommand.Definition

# The release ships x64 and ARM64 zips; Chocolatey has one 64-bit slot, so pick
# by the machine's architecture. Each zip holds a single agentdfir.exe, which
# Chocolatey shims onto PATH from the tools directory.
$arch = $env:PROCESSOR_ARCHITEW6432
if (-not $arch) { $arch = $env:PROCESSOR_ARCHITECTURE }
if ($arch -eq 'ARM64') {
  $url = 'https://github.com/efij/AgentDFIR/releases/download/v5.1.0/agentdfir-v5.1.0-windows-arm64.zip'
  $sha = '9bfb6a12be55f497ad837d75780f42b2939d5371c9c836aa94878f29aad91ff6'
} else {
  $url = 'https://github.com/efij/AgentDFIR/releases/download/v5.1.0/agentdfir-v5.1.0-windows-amd64.zip'
  $sha = '1393e382511a0b972033f7bfb6c85ef3da28706b9050e0be12c70bb158bab253'
}

$packageArgs = @{
  packageName    = 'agentdfir'
  unzipLocation  = $toolsDir
  url64bit       = $url
  checksum64     = $sha
  checksumType64 = 'sha256'
}
Install-ChocolateyZipPackage @packageArgs
