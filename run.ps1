param(
  [ValidateSet('ref','initial','neg-nocache','neg-noresponsive')]
  [string]$Mode = 'ref'
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$src = Join-Path $root 'workspace'
$build = Join-Path $root ('build\' + $Mode)

if (Get-Command flutter -ErrorAction SilentlyContinue) {
  # flutter already on PATH
} elseif (Test-Path 'D:\agentwork\env.ps1') {
  . 'D:\agentwork\env.ps1'
}

if (Test-Path $build) { Remove-Item $build -Recurse -Force }
Copy-Item $src $build -Recurse

if ($Mode -eq 'ref') {
  Copy-Item (Join-Path $root 'solution\lib\*') (Join-Path $build 'lib') -Force
}
if ($Mode -eq 'neg-nocache') {
  Copy-Item (Join-Path $root 'solution\lib\*') (Join-Path $build 'lib') -Force
  Copy-Item (Join-Path $root 'negative\nocache\order_repository.dart') (Join-Path $build 'lib\order_repository.dart') -Force
}
if ($Mode -eq 'neg-noresponsive') {
  Copy-Item (Join-Path $root 'solution\lib\*') (Join-Path $build 'lib') -Force
  $m = Get-Content (Join-Path $root 'solution\lib\main.dart') -Raw
  $m = $m -replace 'final\s+wide\s*=\s*b\.maxWidth\s*>=\s*600;', 'const wide = false;'
  Set-Content (Join-Path $build 'lib\main.dart') -Value $m -Encoding utf8
}

Copy-Item (Join-Path $root 'verifier\verifier_test.dart') (Join-Path $build 'test\verifier_test.dart') -Force

Push-Location $build
try {
  flutter pub get
  flutter test --reporter expanded
  $code = $LASTEXITCODE
} finally {
  Pop-Location
}
Write-Host "MODE=$Mode EXIT=$code"
exit $code
