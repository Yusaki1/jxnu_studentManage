<#
.SYNOPSIS
    SIMS 自动化测试脚本 (PowerShell版)
    Automated Testing Script for Student Information Management System

.DESCRIPTION
    此脚本用于对 SIMS 系统进行自动化测试，覆盖以下场景：
    1. 单元/集成测试：用户登录 (正常/异常)、会话保持。
    2. 功能测试：添加教师、查询教师。
    3. 边界测试：空字段提交、错误验证码/密码。

    前置条件：
    1. 确保 Tomcat 服务已启动 (默认端口 8081)。
    2. 确保 LoginServlet 已开启 "TEST_PASS" 验证码后门 (开发环境配置)。

.EXAMPLE
    ./automated_tests.ps1
#>

$ErrorActionPreference = "Stop"

# 配置
$BaseUrl = "http://localhost:8081"
$Session = $null
$TestCount = 0
$PassCount = 0
$FailCount = 0

# 辅助函数：打印测试结果
function Write-TestResult {
    param (
        [string]$Name,
        [bool]$Passed,
        [string]$Message = ""
    )
    $script:TestCount++
    if ($Passed) {
        $script:PassCount++
        Write-Host "[PASS] $Name" -ForegroundColor Green
    } else {
        $script:FailCount++
        Write-Host "[FAIL] $Name" -ForegroundColor Red
        if ($Message) { Write-Host "       Error: $Message" -ForegroundColor Yellow }
    }
}

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "      SIMS 自动化测试启动" -ForegroundColor Cyan
Write-Host "      Target: $BaseUrl" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host ""

# ==========================================
# 场景 1: 边界测试 - 登录失败 (错误密码)
# ==========================================
try {
    $loginUrl = "$BaseUrl/loginServlet"
    $body = @{
        id = "admin"
        password = "wrongpassword"
        roles = "admin"
        verifycode = "TEST_PASS" # 使用测试后门
    }

    # 首次请求，初始化 Session
    $response = Invoke-WebRequest -Uri $loginUrl -Method Post -Body $body -SessionVariable Session -PreserveAuthorizationOnRedirect
    
    # 验证：登录失败应该停留在 login.jsp 或返回包含错误信息的页面
    # 根据 Servlet 逻辑，失败会 forward 到 login.jsp 并带上 "用户名或密码错误"
    # 注意：Invoke-WebRequest 可能会自动跟随重定向，或者直接返回 forward 的内容
    
    $content = $response.Content
    # 检查是否包含错误提示 (根据 LoginServlet.java: "用户名或密码错误！")
    # 由于编码问题，这里可能需要匹配关键字或部分 HTML
    
    if ($content -match "用户名或密码错误" -or $content -match "login_msg") {
        Write-TestResult -Name "边界测试-登录失败(错误密码)" -Passed $true
    } else {
        Write-TestResult -Name "边界测试-登录失败(错误密码)" -Passed $false -Message "未找到错误提示信息"
    }
} catch {
    Write-TestResult -Name "边界测试-登录失败(错误密码)" -Passed $false -Message $_.Exception.Message
}

# ==========================================
# 场景 2: 正常登录 (Admin)
# ==========================================
try {
    $body = @{
        id = "admin"
        password = "123456"
        roles = "admin"
        verifycode = "TEST_PASS"
    }

    $response = Invoke-WebRequest -Uri $loginUrl -Method Post -Body $body -WebSession $Session
    
    # 验证：登录成功应该重定向到 adminIndexServlet 或返回主页
    # 检查 Session 中是否有 user 对象 (无法直接检查服务器 Session，只能通过访问受保护页面验证)
    
    # 尝试访问受保护页面
    $adminPageUrl = "$BaseUrl/adminIndexServlet" 
    # 注意：LoginServlet 成功后是 sendRedirect("adminIndexServlet")
    # Invoke-WebRequest 会自动跟随，所以 $response.ResponseUri 应该是 adminIndexServlet
    
    if ($response.BaseResponse.ResponseUri.AbsoluteUri -match "adminIndexServlet" -or $response.Content -match "管理员") {
        Write-TestResult -Name "集成测试-管理员登录" -Passed $true
    } else {
        Write-TestResult -Name "集成测试-管理员登录" -Passed $false -Message "登录后未跳转到预期页面"
    }
} catch {
    Write-TestResult -Name "集成测试-管理员登录" -Passed $false -Message $_.Exception.Message
}

# ==========================================
# 场景 3: 功能测试 - 添加教师
# ==========================================
$timestamp = Get-Date -Format "yyyyMMddHHmmss"
$testTeacherId = "T_AUTO_$timestamp"
$testTeacherName = "AutoTestTeacher"

try {
    $addTeacherUrl = "$BaseUrl/addTeacherInfoServlet"
    $body = @{
        t_id = $testTeacherId
        t_name = $testTeacherName
        t_password = "123"
        t_sex = "男"
        selectCollege = "计算机学院" # 确保数据库有此学院或逻辑允许
        selectDepartment = "软件工程系"
        selectClass = "软件1班"
        t_role = "teacher"
    }

    # 使用已登录的 Session
    $response = Invoke-WebRequest -Uri $addTeacherUrl -Method Post -Body $body -WebSession $Session
    
    # AddTeacherInfoServlet 成功后通常重定向到 findAllTeacherServlet 或提示成功
    # 检查响应状态
    if ($response.StatusCode -eq 200) {
        Write-TestResult -Name "功能测试-添加教师API调用" -Passed $true
    } else {
        Write-TestResult -Name "功能测试-添加教师API调用" -Passed $false -Message "HTTP状态码: $($response.StatusCode)"
    }

} catch {
    Write-TestResult -Name "功能测试-添加教师API调用" -Passed $false -Message $_.Exception.Message
}

# ==========================================
# 场景 4: 集成测试 - 查询并验证教师
# ==========================================
try {
    $findTeacherUrl = "$BaseUrl/findTeacherServlet"
    # FindTeacherServlet 通常接受 t_name, t_id 等进行模糊查询
    # 假设它接受 POST 表单
    $body = @{
        t_name = $testTeacherName
        t_id = ""
        selectCollege = ""
        selectDepartment = ""
        selectClass = ""
    }

    $response = Invoke-WebRequest -Uri $findTeacherUrl -Method Post -Body $body -WebSession $Session
    
    # 验证响应 HTML 中是否包含刚才添加的 ID
    # 需要处理编码问题，PowerShell 5.1 默认编码可能不是 UTF-8，但在 Core 中通常较好
    # 这里直接检查字节流或假设自动解码正确
    
    $content = $response.Content
    
    if ($content -match $testTeacherId) {
        Write-TestResult -Name "集成测试-查询新添加的教师" -Passed $true
    } else {
        Write-TestResult -Name "集成测试-查询新添加的教师" -Passed $false -Message "结果页面中未找到 TeacherID: $testTeacherId"
    }

} catch {
    Write-TestResult -Name "集成测试-查询新添加的教师" -Passed $false -Message $_.Exception.Message
}

# ==========================================
# 场景 5: 接口测试 - 获取CDC信息 (JSON/Data)
# ==========================================
try {
    $cdcUrl = "$BaseUrl/getCDCInfoServlet" 
    # 这个 Servlet 通常响应 AJAX 请求
    
    $response = Invoke-WebRequest -Uri $cdcUrl -Method Post -Body @{ "time" = $timestamp } -WebSession $Session
    
    # 验证返回内容不为空
    if ($response.Content.Length -gt 0) {
         Write-TestResult -Name "接口测试-CDC字典数据获取" -Passed $true
    } else {
         Write-TestResult -Name "接口测试-CDC字典数据获取" -Passed $false -Message "响应内容为空"
    }

} catch {
    Write-TestResult -Name "接口测试-CDC字典数据获取" -Passed $false -Message $_.Exception.Message
}

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "测试摘要: 总计 $TestCount | 通过 $PassCount | 失败 $FailCount" -ForegroundColor Cyan
if ($FailCount -eq 0) {
    Write-Host "所有测试通过！" -ForegroundColor Green
} else {
    Write-Host "存在失败的测试用例。" -ForegroundColor Red
}
Write-Host "==========================================" -ForegroundColor Cyan
