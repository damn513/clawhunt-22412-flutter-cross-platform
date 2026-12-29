param([ValidateSet('ref','initial','neg-nocache','neg-noresponsive','neg-cache-corrupt','neg-detail-corrupt','alt-repository','alt-ui','analyze')][string]$Mode='ref')
$ErrorActionPreference='Stop'
$root=Split-Path -Parent $MyInvocation.MyCommand.Path
if(Test-Path 'D:\agentwork\env.ps1'){. 'D:\agentwork\env.ps1'}
$build=Join-Path $root ('build\run_' + $Mode + '_' + (Get-Date -Format 'yyyyMMddHHmmssfff'))
Copy-Item (Join-Path $root 'workspace') $build -Recurse
if($Mode -eq 'ref'){Copy-Item (Join-Path $root 'solution\lib\*') (Join-Path $build 'lib') -Force}
if($Mode -eq 'neg-nocache'){
  Copy-Item (Join-Path $root 'solution\lib\*') (Join-Path $build 'lib') -Force
  Copy-Item (Join-Path $root 'negative\nocache\order_repository.dart') (Join-Path $build 'lib\order_repository.dart') -Force
}
if($Mode -eq 'neg-noresponsive'){
  Copy-Item (Join-Path $root 'negative\noresponsive\*.dart') (Join-Path $build 'lib') -Force
}
if($Mode -eq 'neg-cache-corrupt'){
  Copy-Item (Join-Path $root 'solution\lib\*') (Join-Path $build 'lib') -Force
  Copy-Item (Join-Path $root 'negative\cache-corrupt\order_cache.dart') (Join-Path $build 'lib\order_cache.dart') -Force
}
if($Mode -eq 'neg-detail-corrupt'){
  Copy-Item (Join-Path $root 'solution\lib\*') (Join-Path $build 'lib') -Force
  Copy-Item (Join-Path $root 'negative\detail-corrupt\main.dart') (Join-Path $build 'lib\main.dart') -Force
}
if($Mode -eq 'alt-repository'){
  Copy-Item (Join-Path $root 'alt\repository_variant\lib\*') (Join-Path $build 'lib') -Force
}
if($Mode -eq 'alt-ui'){
  Copy-Item (Join-Path $root 'alt\ui_variant\lib\*') (Join-Path $build 'lib') -Force
}
Copy-Item (Join-Path $root 'verifier\verifier_test.dart') (Join-Path $build 'test\verifier_test.dart') -Force
Push-Location $build
try {
  flutter pub get --offline | Out-Host
  if($Mode -eq 'analyze'){flutter analyze; $code=$LASTEXITCODE}
  else {flutter test --reporter expanded; $code=$LASTEXITCODE}
} finally {Pop-Location}
Write-Host "MODE=$Mode EXIT=$code"
exit $code
