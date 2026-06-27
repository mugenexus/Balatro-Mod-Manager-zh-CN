$ErrorActionPreference = "Stop"

$defaultInstallDir = "C:\app\Balatro Mod Manager"
$patchDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$sourceExe = Join-Path $patchDir "BMM.zh-CN.exe"

if (-not (Test-Path -LiteralPath $sourceExe)) {
  throw "找不到补丁文件：$sourceExe"
}

$installDir = $defaultInstallDir
if ($args.Count -gt 0 -and -not [string]::IsNullOrWhiteSpace($args[0])) {
  $installDir = $args[0]
}

$targetExe = Join-Path $installDir "BMM.exe"
if (-not (Test-Path -LiteralPath $targetExe)) {
  throw "找不到 Balatro Mod Manager：$targetExe。可用参数指定安装目录：.\install_zh_patch.ps1 'D:\path\Balatro Mod Manager'"
}

$running = Get-Process -Name "BMM" -ErrorAction SilentlyContinue
if ($running) {
  Write-Host "检测到 BMM 正在运行，正在关闭..."
  $running | Stop-Process -Force
  Start-Sleep -Milliseconds 500
}

$stamp = Get-Date -Format "yyyyMMdd-HHmmss"
$backupExe = Join-Path $installDir "BMM.exe.bak-zhpatch-$stamp"
Copy-Item -LiteralPath $targetExe -Destination $backupExe -Force
Copy-Item -LiteralPath $sourceExe -Destination $targetExe -Force

Write-Host "汉化补丁安装完成。"
Write-Host "目标文件：$targetExe"
Write-Host "备份文件：$backupExe"
