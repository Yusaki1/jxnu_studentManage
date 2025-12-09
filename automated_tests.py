import urllib.request
import urllib.parse
import http.cookiejar
import json
import datetime
import sys

# Configuration
BASE_URL = "http://localhost:8081"
TEST_COUNT = 0
PASS_COUNT = 0
FAIL_COUNT = 0

# Cookie Jar for Session Management
cookie_jar = http.cookiejar.CookieJar()
opener = urllib.request.build_opener(urllib.request.HTTPCookieProcessor(cookie_jar))
urllib.request.install_opener(opener)

def write_test_result(name, passed, message=""):
    global TEST_COUNT, PASS_COUNT, FAIL_COUNT
    TEST_COUNT += 1
    if passed:
        PASS_COUNT += 1
        print(f"\033[92m[PASS] {name}\033[0m")
    else:
        FAIL_COUNT += 1
        print(f"\033[91m[FAIL] {name}\033[0m")
        if message:
            print(f"\033[93m       Error: {message}\033[0m")

print("\033[96m==========================================")
print(f"      SIMS 自动化测试启动 (Python版)")
print(f"      Target: {BASE_URL}")
print("==========================================\033[0m\n")

# ==========================================
# Scenario 1: Boundary Test - Login Failure
# ==========================================
try:
    login_url = f"{BASE_URL}/loginServlet"
    data = urllib.parse.urlencode({
        "id": "admin",
        "password": "wrongpassword",
        "roles": "admin",
        "verifycode": "TEST_PASS"
    }).encode()
    
    req = urllib.request.Request(login_url, data=data, method="POST")
    try:
        with opener.open(req) as response:
            content = response.read().decode('utf-8')
            # Check for error message
            if "用户名或密码错误" in content or "login_msg" in content:
                write_test_result("边界测试-登录失败(错误密码)", True)
            else:
                write_test_result("边界测试-登录失败(错误密码)", False, "未找到错误提示信息")
    except Exception as e:
        write_test_result("边界测试-登录失败(错误密码)", False, str(e))

except Exception as e:
    write_test_result("边界测试-登录失败(错误密码)", False, str(e))

# ==========================================
# Scenario 2: Integration Test - Admin Login
# ==========================================
try:
    login_url = f"{BASE_URL}/loginServlet"
    data = urllib.parse.urlencode({
        "id": "admin",
        "password": "admin",
        "roles": "admin",
        "verifycode": "TEST_PASS"
    }).encode()
    
    req = urllib.request.Request(login_url, data=data, method="POST")
    with opener.open(req) as response:
        final_url = response.geturl()
        content = response.read().decode('utf-8')
        
        print(f"Debug: Login Cookies: {[cookie.name + '=' + cookie.value for cookie in cookie_jar]}")
        
        if "adminIndexServlet" in final_url or "功能" in content:
            write_test_result("集成测试-管理员登录", True)
        else:
            write_test_result("集成测试-管理员登录", False, f"登录后未跳转到预期页面. URL: {final_url}. Title: {content.split('<title>')[1].split('</title>')[0] if '<title>' in content else 'No Title'}")

except Exception as e:
    write_test_result("集成测试-管理员登录", False, str(e))

# ==========================================
# Scenario 3: Functional Test - Add Teacher
# ==========================================
timestamp = datetime.datetime.now().strftime("%H%M%S")
test_teacher_id = f"T{timestamp}"
test_teacher_name = "AutoTestTeacher"

try:
    add_url = f"{BASE_URL}/addTeacherInfoServlet"
    data = urllib.parse.urlencode({
        "teacher-id": test_teacher_id,
        "teacher-name": test_teacher_name,
        "teacher-sex": "男",
        "teacher-education": "硕士",
        "teacher-title": "讲师",
        "selectCollege": "计算机学院",
        "selectDepartment": "软件工程系",
        "selectClass": "软件1班"
    }).encode()
    
    req = urllib.request.Request(add_url, data=data, method="POST")
    with opener.open(req) as response:
        content = response.read().decode('utf-8')
        if response.status == 200 and "添加成功" in content:
            write_test_result("功能测试-添加教师API调用", True)
        else:
            write_test_result("功能测试-添加教师API调用", False, f"未收到成功确认. 状态码: {response.status}. 响应片段: {content[:100]}")

except Exception as e:
    write_test_result("功能测试-添加教师API调用", False, str(e))

# ==========================================
# Scenario 4: Integration Test - Verify Teacher
# ==========================================
try:
    find_url = f"{BASE_URL}/teacherListServlet"
    data = urllib.parse.urlencode({
        "t_name": test_teacher_name,
        "t_id": test_teacher_id,
        "verifycode": "TEST_PASS"
    }).encode()
    
    req = urllib.request.Request(find_url, data=data, method="POST")
    with opener.open(req) as response:
        content = response.read().decode('utf-8')
        if test_teacher_id in content:
            write_test_result("集成测试-查询新添加的教师", True)
        else:
            write_test_result("集成测试-查询新添加的教师", False, f"结果页面中未找到 TeacherID: {test_teacher_id}. Title: {content.split('<title>')[1].split('</title>')[0] if '<title>' in content else 'No Title'}")

except Exception as e:
    write_test_result("集成测试-查询新添加的教师", False, str(e))

# ==========================================
# Scenario 5: API Test - Get CDC Info
# ==========================================
try:
    cdc_url = f"{BASE_URL}/getCDCInfoServlet"
    # Action 'getDepartments' requires 'college' param
    data = urllib.parse.urlencode({
        "action": "getDepartments",
        "college": "计算机学院"
    }).encode()
    
    req = urllib.request.Request(cdc_url, data=data, method="POST")
    with opener.open(req) as response:
        content = response.read().decode('utf-8')
        if len(content) > 0 and "[" in content:
             # Basic check for JSON array
            write_test_result("接口测试-CDC字典数据获取", True)
        else:
            write_test_result("接口测试-CDC字典数据获取", False, f"响应不符合预期: {content[:50]}...")

except Exception as e:
    write_test_result("接口测试-CDC字典数据获取", False, str(e))

print("\n\033[96m==========================================")
print(f"测试摘要: 总计 {TEST_COUNT} | 通过 {PASS_COUNT} | 失败 {FAIL_COUNT}")
if FAIL_COUNT == 0:
    print("\033[92m所有测试通过！\033[0m")
else:
    print("\033[91m存在失败的测试用例。\033[0m")
print("==========================================\033[0m")
