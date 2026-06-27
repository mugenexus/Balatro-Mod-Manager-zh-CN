# Balatro Mod Manager 汉化补丁

适用版本：Balatro Mod Manager 0.4.1

默认安装目录：

```powershell
C:\app\Balatro Mod Manager
```

## 安装

右键 PowerShell 运行：

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
.\install_zh_patch.ps1
```

如果安装目录不是默认路径：

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
.\install_zh_patch.ps1 "D:\你的路径\Balatro Mod Manager"
```

安装脚本会自动关闭正在运行的 BMM，并把原 `BMM.exe` 备份成：

```text
BMM.exe.bak-zhpatch-时间戳
```

## 还原

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
.\uninstall_restore.ps1
```

如果安装目录不是默认路径：

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
.\uninstall_restore.ps1 "D:\你的路径\Balatro Mod Manager"
```

## 文件

- `BMM.zh-CN.exe`：汉化版主程序
- `install_zh_patch.ps1`：安装补丁
- `uninstall_restore.ps1`：还原补丁安装前备份
