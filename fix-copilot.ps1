# 修复Edge浏览器Copilot侧边栏的脚本
# 检查管理员权限
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]"Administrator")
if (-not $isAdmin) {
    Write-Host "错误：需要管理员权限运行此脚本" -ForegroundColor Red
    Write-Host "请在Windows Terminal中以管理员身份运行此脚本" -ForegroundColor Yellow
    cmd /c pause
    exit 1
}
Write-Host "以管理员身份运行" -ForegroundColor Green
Write-Host ""
Write-Host "=== 重要提示 ===" -ForegroundColor Yellow
Write-Host "请在继续前关闭所有Microsoft Edge浏览器窗口" -ForegroundColor Yellow
Write-Host "操作方法：" -ForegroundColor Yellow
Write-Host "  1. 点击Edge浏览器右上角的三个点菜单" -ForegroundColor Cyan
Write-Host "  2. 选择 '关闭 Microsoft Edge' 按钮" -ForegroundColor Cyan
Write-Host "  3. 确认所有Edge窗口已关闭" -ForegroundColor Cyan
Write-Host ""
Write-Host "按任意键继续..." -ForegroundColor Gray
cmd /c pause
Write-Host ""
Write-Host "第一步：验证Edge浏览器已关闭..." -ForegroundColor Cyan
# 验证Edge进程已关闭
Write-Host "进行3次检测，确保Edge浏览器已完全关闭..." -ForegroundColor Cyan
$maxRetries = 3
$checkCount = 0
$allKilled = $false

while ($checkCount -lt $maxRetries) {
    $processes = Get-Process -Name msedge -ErrorAction SilentlyContinue
    if ($null -eq $processes) {
        Write-Host "  ✓ 第 $($checkCount + 1) 次检测：未检测到Edge进程" -ForegroundColor Green
        $allKilled = $true
        break
    }
    else {
        Write-Host "  ✗ 第 $($checkCount + 1) 次检测：仍有 $($processes.Count) 个Edge进程运行" -ForegroundColor Red
        if ($checkCount -lt $maxRetries - 1) {
            Write-Host "  等待2秒后重试..." -ForegroundColor Yellow
            Start-Sleep -Seconds 2
        }
    }
    $checkCount++
}

if (-not $allKilled) {
    Write-Host "错误：Edge浏览器仍在运行" -ForegroundColor Red
    Write-Host "请完全关闭所有Edge窗口（右上角菜单 -> 关闭 Microsoft Edge）后重试" -ForegroundColor Yellow
    cmd /c pause
    exit 1
}

Write-Host "Edge浏览器已确认完全关闭" -ForegroundColor Green
Write-Host ""
Write-Host "第二步：修改配置文件..." -ForegroundColor Cyan
$filePath = "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Local State"
if (-not (Test-Path $filePath)) {
    Write-Host "错误：找不到Local State文件" -ForegroundColor Red
    cmd /c pause
    exit 1
}
$content = Get-Content -Path $filePath -Raw -Encoding UTF8
if ($content -match '"variations_country":"CN"') {
    $newContent = $content -replace '"variations_country":"CN"', '"variations_country":"US"'
    Set-Content -Path $filePath -Value $newContent -Encoding UTF8 -Force
    Write-Host "成功修改：CN -> US" -ForegroundColor Green
}
elseif ($content -match '"variations_country":"US"') {
    Write-Host "配置已是US" -ForegroundColor Green
}
else {
    Write-Host "未找到variations_country配置" -ForegroundColor Yellow
}
Write-Host ""
Write-Host "修复完成！" -ForegroundColor Green
Write-Host "按任意键退出..." -ForegroundColor Gray
cmd /c pause
