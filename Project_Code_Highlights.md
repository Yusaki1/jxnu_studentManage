# 项目功能实现亮点代码解析

以下是我们在开发学生信息管理系统 (SIMS) 过程中实现的几个关键功能模块的代码亮点，展示了系统在**数据查询灵活性**、**性能优化**以及**前后端交互体验**方面的设计。

---

## 1. 动态 SQL 构建 (灵活查询)

**功能描述**：
在“查询教师”或“查询学生”功能中，用户可能只输入姓名，也可能只输入工号，或者两者都输入。我们需要根据用户的输入动态生成 SQL 语句。

**代码片段 (`src/dao/impl/TeacherDaoImpl.java`)**：

```java
@Override
public List<Teacher> findByCondition(Map<String, String[]> condition) {
    try {
        // 1. 定义基础 SQL
        String sql = "select * from teacher where 1=1";
        StringBuilder sb = new StringBuilder(sql);
        Set<String> keySet = condition.keySet();
        List<Object> params = new ArrayList<Object>();
        // 2. 遍历参数 map，动态拼接 SQL
        for (String key : keySet) {
            if("t_name".equals(key) || "t_id".equals(key)){
                String value = condition.get(key)[0];
                // 3. 判断参数是否有值，防止空指针或空字符串查询
                if (value != null && !"".equals(value)) {
                    sb.append(" and "+key+" like ? "); // 使用模糊查询
                    params.add("%"+value+"%");         // 添加对应的参数值
                }
            }
        }
        // 4. 执行查询
        return template.query(sb.toString(), new BeanPropertyRowMapper<Teacher>(Teacher.class), params.toArray());
    } catch (DataAccessException e) {
        e.printStackTrace();
        return null;
    }
}
```

**解析**：
*   **`where 1=1` 技巧**：这是一个经典的 SQL 技巧，方便后续直接使用 `and` 拼接条件，无需判断是否是第一个条件。
*   **动态参数绑定**：使用 `List<Object> params` 收集参数值，最后转为数组传给 `JdbcTemplate`，有效防止了 SQL 注入攻击。
*   **模糊查询**：使用 `like` 配合 `%`，提升了用户体验，支持部分匹配。

---

## 2. 数据库连接池封装 (性能优化)

**功能描述**：
为了避免频繁创建和销毁数据库连接带来的性能开销，我们集成了阿里巴巴的 **Druid** 连接池，并封装了工具类。

**代码片段 (`src/utils/JDBCUtils.java`)**：

```java
public class JDBCUtils {
    private static DataSource dataSource;
    
    // 静态代码块，类加载时仅执行一次，初始化连接池
    static {
        try {
            Properties properties = new Properties();
            // 加载 druid.properties 配置文件
            properties.load(JDBCUtils.class.getClassLoader().getResourceAsStream("druid.properties"));
            // 工厂模式创建连接池
            dataSource = DruidDataSourceFactory.createDataSource(properties);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
    // 提供获取连接的静态方法
    public static Connection getConnection() throws SQLException {
        return dataSource.getConnection();
    }
    
    // ... 资源释放方法 (close) ...
}
```

**解析**：
*   **静态初始化**：确保连接池只被创建一次（单例模式的思想），节省系统资源。
*   **配置分离**：将数据库连接信息（URL, 用户名, 密码）放在 `druid.properties` 文件中，修改配置无需重新编译代码，提高了系统的可维护性。
*   **资源统一管理**：统一的 `getConnection` 和 `close` 方法，规范了团队的开发标准，防止连接泄漏。

---

## 3. AJAX 级联数据交互 (用户体验)

**功能描述**：
在添加/修改人员信息时，选择“学院”后，“系别”下拉框会自动更新；选择“系别”后，“班级”会自动更新。这需要后端提供 JSON 数据支持。

**代码片段 (`src/web/servlet/cdc/GetCDCInfoServlet.java`)**：

```java
@WebServlet("/getCDCInfoServlet")
public class GetCDCInfoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // 设置响应类型为 JSON
        response.setContentType("application/json;charset=utf-8");
        
        String action = request.getParameter("action");
        CDCService service = new CDCServiceImpl();
        ObjectMapper mapper = new ObjectMapper(); // Jackson 库，用于 Java 对象转 JSON

        if ("getDepartments".equals(action)) {
            // 根据前端传来的学院，查询对应的系别列表
            String college = request.getParameter("college");
            List<String> departments = service.findDepartmentsByCollege(college);
            // 将 List 转换为 JSON 数组并写回响应流
            mapper.writeValue(response.getWriter(), departments);
        } else if ("getClasses".equals(action)) {
            // ... 类似的班级查询逻辑 ...
        }
    }
}
```

**解析**：
*   **JSON 响应**：通过 `response.setContentType("application/json...")` 明确告知前端返回的是数据而非页面。
*   **Jackson 集成**：使用 `ObjectMapper` 自动将 Java 的 `List` 对象序列化为 JSON 字符串（如 `["软件工程", "计算机科学"]`），大大简化了数据格式化工作。
*   **异步处理**：此 Servlet 专为 AJAX 请求服务，实现了页面无刷新的数据动态加载，提升了操作流畅度。
