# Edge Copilot 修复工具

[English Version](README.md)

## 项目说明

这是一个PowerShell脚本，用于修复Microsoft Edge浏览器的Copilot侧边栏功能。通过修改Edge浏览器的地区配置，将其从CN（中国）改为US（美国），从而启用Copilot侧边栏的访问权限。

## 主要特性

- ✅ **管理员权限检查**：确保脚本以管理员身份运行
- ✅ **Edge进程验证**：修改前确认Edge浏览器已完全关闭
- ✅ **安全配置更新**：安全地修改本地配置文件以启用Copilot
- ✅ **友好的用户提示**：清晰的中文步骤说明
- ✅ **完善的错误处理**：全面的错误检查和恢复指导

## 系统需求

- **操作系统**：Windows 10 或更高版本
- **浏览器**：Microsoft Edge（任何最新版本）
- **权限**：需要管理员权限
- **Shell**：PowerShell（Windows 11自带PowerShell 7+）

## 安装方法

### 方法一：克隆仓库
```bash
git clone https://github.com/yourusername/edge-copilot-fixer.git
cd edge-copilot-fixer
```

### 方法二：直接下载
直接下载 `fix-copilot.ps1` 文件到本地

## 使用方法

### 第一步：准备工作
1. **完全关闭所有Microsoft Edge窗口**：
   - 点击Edge右上角的菜单按钮（三个点）
   - 选择"关闭 Microsoft Edge"
   - 确认所有Edge窗口已关闭

### 第二步：运行脚本
1. 以**管理员身份**打开Windows Terminal或PowerShell
2. 进入脚本所在目录
3. 执行脚本：
```powershell
.\fix-copilot.ps1
```

### 第三步：跟随提示操作
- 脚本将自动验证Edge是否已关闭
- 按任意键继续
- 配置文件将自动更新
- 完成后会显示成功提示

### 第四步：验证修复
1. 重新打开Microsoft Edge
2. Copilot侧边栏应该现在可用
3. 点击侧边栏中的Copilot图标即可使用

## 脚本工作原理

脚本执行以下操作：

1. **检查管理员权限**：验证脚本是否以管理员身份运行
2. **验证Edge状态**：进行3次检查（每次间隔2秒），确保Edge浏览器完全关闭
3. **修改配置文件**：更新Edge的本地配置文件：
   - 文件位置：`%LOCALAPPDATA%\Microsoft\Edge\User Data\Local State`
   - 修改内容：`"variations_country":"CN"` → `"variations_country":"US"`
4. **提供反馈**：全程显示操作状态和结果信息

## 配置文件位置

- **文件路径**：`C:\Users\{用户名}\AppData\Local\Microsoft\Edge\User Data\Local State`
- **修改参数**：`variations_country`
- **修改内容**：CN（被禁用的地区）→ US（启用地区）

## 常见问题排查

### 问题：提示"需要管理员权限"
**解决方案**：
- 右键点击PowerShell选择"以管理员身份运行"
- 或在Windows Terminal中以管理员身份打开

### 问题：提示"Edge浏览器仍在运行"
**解决方案**：
- 使用 `Alt + F4` 快捷键关闭所有Edge窗口
- 打开任务管理器（`Ctrl + Shift + Esc`）检查是否有遗留的Edge进程
- 强制结束任何残留进程

### 问题：找不到Local State文件
**解决方案**：
- 确保已安装Microsoft Edge
- 尝试重新安装Edge
- 检查文件路径：`%LOCALAPPDATA%\Microsoft\Edge\User Data\`

### 问题：运行脚本后Copilot仍不可用
**解决方案**：
- 确保代理环境正确,减少裸连访问
- 重启计算机
- 清空Edge缓存和Cookie
- 如果问题仍未解决，尝试重新安装Edge
- 检查网络连接

## 安全提示

⚠️ **重要注意**：
- 脚本将修改Edge配置文件
- 如有顾虑，可先备份Edge配置文件
- 修改过程中必须完全关闭Edge
- 需要管理员权限运行
- 执行前请确保信任脚本来源

## 兼容性

| 组件 | 版本 |
|------|------|
| Windows | 10, 11 |
| PowerShell | 5.0 及以上 |
| Edge | 所有最新版本 |
| Copilot | 最新版本 |

## 贡献指南

欢迎贡献！您可以：
- 报告bug和问题
- 提出改进建议
- 提交pull request
- 提供反馈意见

## 许可证

本项目仅供个人使用。请查阅当地相关法规以了解浏览器配置修改的合法性。

## 免责声明

本脚本会修改您的Microsoft Edge配置。使用本脚本的风险由您自行承担。作者对因使用本脚本而导致的任何问题或数据丢失概不负责。

## 获取帮助

如果遇到问题：
1. 查看上述故障排查部分
2. 查看脚本注释了解更多信息
3. 确保满足所有前置条件
4. 尝试在其他用户账户上运行

---

**最后更新**：2026年1月
