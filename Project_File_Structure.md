# 系统文件结构与功能解析

整个学生信息管理系统 (SIMS) 遵循标准的 **Java Web (MVC)** 架构。下面详细解析前端、后端及其他关键文件的作用。

---

## 1. 前端文件 (View Layer)
前端主要负责页面展示和用户交互，文件位于 `web/` 目录下。

### 1.1 JSP 页面 (`web/` 和 `web/WEB-INF/`)
*   **公共页面** (`web/`):
    *   `login.jsp`: 用户登录页面。
    *   `index.jsp`: 系统首页（通常跳转到登录页）。
    *   `register.jsp`: 学生注册页面。
    *   `error.jsp`: 通用错误提示页面。
    *   `footer.jsp`: 页面底部版权信息。
*   **受保护页面** (`web/WEB-INF/`): 为了安全，核心业务页面放在 `WEB-INF` 下，禁止直接访问，必须通过 Servlet 跳转。
    *   `admin/`: 管理员相关页面（如 `addStudent.jsp`, `aIndex.jsp`）。
    *   `student/`: 学生相关页面（如 `studentOptionalCourse.jsp`, `sIndex.jsp`）。
    *   `teacher/`: 教师相关页面（如 `teacherOptionalCourse.jsp`, `tIndex.jsp`）。
    *   `notify/`: 公告相关页面。

### 1.2 静态资源 (`web/css/`, `web/js/`, `web/lay/`)
*   **LayUI 框架**：
    *   `web/layui.js`, `web/layui.all.js`: LayUI 核心库文件。
    *   `web/css/layui.css`: LayUI 样式表。
    *   `web/lay/modules/`: LayUI 的各个功能模块（如 `table.js`, `form.js`, `layer.js` 弹窗）。
*   **自定义资源**：
    *   `web/css/login.css`: 登录页面的专属样式。
    *   `web/css/style.css`: 全局自定义样式。
    *   `web/images/`: 存放背景图、图标等图片资源。

---

## 2. 后端文件 (Controller & Model Layer)
后端负责业务逻辑处理和数据库操作，文件位于 `src/` 目录下。

### 2.1 控制层 Servlet (`src/web/servlet/`)
接收前端请求，调用 Service 层，并决定跳转哪个页面。
*   `login/`: 处理登录、注册、注销（如 `LoginServlet.java`）。
*   `student/`: 处理学生端的请求（如 `DoSelectCourseServlet.java` 选课）。
*   `teacher/`: 处理教师端的请求（如 `UpdateScoreServlet.java` 改分）。
*   `admin/`: 处理管理员的请求（如 `AddStudentServlet.java` 添加学生）。
*   `cdc/`: 处理学院-系别-班级的级联数据请求（如 `GetCDCInfoServlet.java`）。

### 2.2 业务逻辑层 Service (`src/service/`)
封装具体的业务逻辑，事务控制。
*   `impl/StudentServiceImpl.java`: 实现学生相关的业务逻辑。
*   `impl/TeacherServiceImpl.java`: 实现教师相关的业务逻辑。
*   **接口** (`StudentService.java`): 定义业务标准。

### 2.3 数据访问层 DAO (`src/dao/`)
直接与数据库交互，执行 SQL 语句。
*   `impl/StudentDaoImpl.java`: 执行对 `student` 表的增删改查。
*   `impl/TeacherDaoImpl.java`: 执行对 `teacher` 表的操作。
*   `utils/JDBCUtils.java`: 数据库连接池工具类。

### 2.4 实体类 Domain (`src/domain/`)
对应数据库表的 Java 对象 (POJO)。
*   `Student.java`, `Teacher.java`, `Course.java`, `CDC.java` 等。

---

## 3. 配置文件与构建工具 (Configuration)

### 3.1 核心配置
*   `src/druid.properties`: **数据库配置文件**。包含数据库 URL、用户名、密码以及连接池参数。
*   `web/WEB-INF/web.xml`: **Web 应用部署描述符**。配置了 Servlet 映射、过滤器 (Filter) 和欢迎页面。

### 3.2 项目构建
*   `pom.xml`: **Maven 项目对象模型**。管理项目的依赖库（如 `mysql-connector`, `druid`, `jstl` 等）和构建插件（如 `tomcat7-maven-plugin`）。
*   `sims.sql`: **数据库脚本**。包含了建表语句和初始测试数据，用于初始化数据库。

---

## 4. 总结
*   **前端** = JSP (页面结构) + CSS (样式) + LayUI/JS (交互)。
*   **后端** = Servlet (控制) + Service (业务) + DAO (数据) + Domain (实体)。
*   **支撑** = XML/Properties (配置) + Maven (构建)。
