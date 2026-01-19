# UWFMGR 管理工具

这是一个基于 Delphi 开发的 Windows `uwfmgr.exe` 图形化管理工具，使用了 DevExpress VCL 控件库。

## 运行前提
- **操作系统**: Windows 10/11 企业版/IoT 企业版，且已启用 Unified Write Filter (UWF) 功能。
- **权限**: 必须以 **管理员身份** 运行。
- **开发环境**: Delphi 10.4+, DevExpress VCL v21.2+。

## 安装说明
1. 编译 `UWFMgrGUI.dpr` 项目。
2. 确保 `uwfmgr.exe` 在系统 PATH 路径中（通常位于 `C:\Windows\System32\uwfmgr.exe`）。
3. 以管理员身份运行 `UWFMgrGUI.exe`。

## 项目结构
- `Source\Core`: 核心逻辑单元 (`uUWFMgr`, `uLogger`)。
- `Source\UI`: VCL 窗体和 Frame。
- `Source\Tests`: 单元测试。

## 编译方法
使用 Delphi IDE 打开 `UWFMgrGUI.dpr`。确保已配置 DevExpress 的库路径。点击构建并运行。
