$ErrorActionPreference = "Stop"

$defaultInstallDir = "C:\app\Balatro Mod Manager"
$installDir = $defaultInstallDir
if ($args.Count -gt 0 -and -not [string]::IsNullOrWhiteSpace($args[0])) {
  $installDir = $args[0]
}

$targetExe = Join-Path $installDir "BMM.exe"
$latestBackup = Get-ChildItem -LiteralPath $installDir -Filter "BMM.exe.bak-zhpatch-*" -File |
  Sort-Object LastWriteTime -Descending |
  Select-Object -First 1

if (-not $latestBackup) {
  throw "未找到由汉化补丁创建的备份：$installDir\BMM.exe.bak-zhpatch-*"
}

$running = Get-Process -Name "BMM" -ErrorAction SilentlyContinue
if ($running) {
  Write-Host "检测到 BMM 正在运行，正在关闭..."
  $running | Stop-Process -Force
  Start-Sleep -Milliseconds 500
}

Copy-Item -LiteralPath $latestBackup.FullName -Destination $targetExe -Force

Write-Host "已还原到补丁安装前的版本。"
Write-Host "已使用备份：$($latestBackup.FullName)"
