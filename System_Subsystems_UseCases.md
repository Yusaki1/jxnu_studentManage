# 系统子系统划分与用例图

基于项目代码结构与功能分析，我们将学生信息管理系统 (SIMS) 划分为三个核心子系统：**管理员子系统**、**教师子系统**和**学生子系统**。

---

## 1. 管理员子系统 (Administrator Subsystem)

**功能描述**：
管理员拥有系统的最高权限，主要负责维护系统的基础数据（如学生、教师、学院信息）以及系统级别的管理任务（如公告、文件）。

**主要用例**：
*   **学生管理**：包括添加、查询、修改和删除学生信息。
*   **教师管理**：包括添加、查询、修改和删除教师信息。
*   **选课管理**：查看全校学生的选课情况，对选课记录进行维护。
*   **学院专业管理**：设置和维护学院、系别、班级等组织架构信息。
*   **系统管理**：发布系统公告、上传共享文件、修改管理员密码。

**用例图 (Mermaid)**：

```mermaid
usecaseDiagram
    actor "管理员 (Admin)" as Admin

    package "管理员子系统" {
        usecase "学生信息管理" as UC_Manage_Student
        usecase "教师信息管理" as UC_Manage_Teacher
        usecase "选课信息管理" as UC_Manage_Course
        usecase "学院/专业管理" as UC_Manage_CDC
        usecase "发布公告/文件" as UC_Manage_System
        usecase "修改密码" as UC_Admin_Pwd
    }

    Admin --> UC_Manage_Student
    Admin --> UC_Manage_Teacher
    Admin --> UC_Manage_Course
    Admin --> UC_Manage_CDC
    Admin --> UC_Manage_System
    Admin --> UC_Admin_Pwd
```

---

## 2. 教师子系统 (Teacher Subsystem)

**功能描述**：
教师子系统专注于教学相关的业务流程，包括课程的开设、维护以及对学生成绩的录入与管理。

**主要用例**：
*   **课程管理**：申请开设新课程、查询自己教授的课程、修改课程信息、删除课程。
*   **成绩管理**：查看选修自己课程的学生列表，并为学生录入或修改成绩。
*   **信息查询**：查询本学院的学生通讯录和教师通讯录。
*   **个人管理**：维护个人基本信息、修改登录密码、下载系统文件。

**用例图 (Mermaid)**：

```mermaid
usecaseDiagram
    actor "教师 (Teacher)" as Teacher

    package "教师子系统" {
        usecase "开设/管理课程" as UC_Course_Manage
        usecase "录入/修改成绩" as UC_Score_Manage
        usecase "查询本院学生" as UC_View_Student
        usecase "查询本院教师" as UC_View_Teacher
        usecase "维护个人信息" as UC_Teacher_Info
        usecase "修改密码" as UC_Teacher_Pwd
    }

    Teacher --> UC_Course_Manage
    Teacher --> UC_Score_Manage
    Teacher --> UC_View_Student
    Teacher --> UC_View_Teacher
    Teacher --> UC_Teacher_Info
    Teacher --> UC_Teacher_Pwd
```

---

## 3. 学生子系统 (Student Subsystem)

**功能描述**：
学生子系统主要服务于学生的学习流程，核心功能是选课和成绩查询。

**主要用例**：
*   **选课中心**：浏览可选课程列表，进行选课操作。
*   **我的选课**：查看已选修的课程，查询课程成绩。
*   **信息查询**：查询本学院的学生通讯录和教师通讯录。
*   **个人管理**：查看个人档案信息、修改登录密码、下载系统文件。

**用例图 (Mermaid)**：

```mermaid
usecaseDiagram
    actor "学生 (Student)" as Student

    package "学生子系统" {
        usecase "在线选课" as UC_Select_Course
        usecase "查询成绩/已选课程" as UC_View_Score
        usecase "查询本院学生" as UC_View_Student_S
        usecase "查询本院教师" as UC_View_Teacher_S
        usecase "查看个人信息" as UC_Student_Info
        usecase "修改密码" as UC_Student_Pwd
    }

    Student --> UC_Select_Course
    Student --> UC_View_Score
    Student --> UC_View_Student_S
    Student --> UC_View_Teacher_S
    Student --> UC_Student_Info
    Student --> UC_Student_Pwd
```
