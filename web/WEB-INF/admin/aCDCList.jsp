<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>学院专业查询</title>
    <link rel="stylesheet" href="./css/layui.css">
    <link rel="stylesheet" href="./css/style.css">
    <script src="./layui.js"></script>
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
</head>
<body class="layui-layout-body" style="background-color: #F2F2F2">
<jsp:include page="/filterLogin.jsp"></jsp:include>
<jsp:include page="/WEB-INF/admin/aHeader.jsp"></jsp:include>
<jsp:include page="/WEB-INF/admin/adminNav.jsp"></jsp:include>
<div class="layui-layout layui-layout-admin">
    <div class="layui-body">
        <!-- 内容主体区域 -->
        <div style="padding: 15px;">
                <span class="layui-breadcrumb">
                    <a href="">管理员</a>
                    <a href="">学院专业管理</a>
                    <a><cite>学院专业查询</cite></a>
                </span>
            <form style="padding-top: 20px;" action="${pageContext.request.contextPath}/cdcListServlet" method="post">
                <div class="layui-form-item">
                    <div class="layui-inline">
                        <label class="layui-form-label" style="width: auto;">学院</label>
                        <div class="layui-input-inline">
                            <input type="text" name="college" value="${condition.college[0]}" autocomplete="off" class="layui-input">
                        </div>
                        <label class="layui-form-label" style="width: auto;">专业</label>
                        <div class="layui-input-inline">
                            <input type="text" name="department" value="${condition.department[0]}" autocomplete="off" class="layui-input">
                        </div>

                        <div class="layui-input-inline">
                            <button type="submit" class="layui-btn">查询</button>
                        </div>
                    </div>
                </div>
            </form>
            <table class="layui-table" lay-filter="test">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>学院</th>
                    <th>专业</th>
                    <th>班级</th>
                    <th>操作</th>
                </tr>
                </thead>

                <c:forEach items="${cdcs}" var="cdc" varStatus="c">
                    <tr>
                        <td>${c.count}</td>
                        <td>${cdc.college}</td>
                        <td>${cdc.department}</td>
                        <td>${cdc.cclass}</td>
                        <td>
                            <a class="layui-btn layui-btn-normal" href="${pageContext.request.contextPath}/updateCDCServlet?college=${cdc.college}&department=${cdc.department}&cclass=${cdc.cclass}">修改</a>
                            <a class="layui-btn layui-btn-danger" href="javascript:deleteCDC('${cdc.college}','${cdc.department}','${cdc.cclass}');">删除</a>
                        </td>
                    </tr>
                </c:forEach>
            </table>
            <jsp:include page="/footer.jsp"></jsp:include>
        </div>
    </div>
</div>


<script type="text/javascript">
    $("#nav li:nth-child(4) dl dd:nth-child(1)").addClass("layui-this");
    $("#nav li:nth-child(4)").addClass("layui-nav-itemed");

    function deleteCDC(college, department, cclass) {
        if(confirm("确定要删除 " + college + " " + department + " " + cclass + " 吗？")){
            location.href = "${pageContext.request.contextPath}/deleteCDCServlet?college="+encodeURI(college)+"&department="+encodeURI(department)+"&cclass="+encodeURI(cclass);
        }
    }
</script>
<script>
    //JavaScript代码区域
    layui.use('element', function(){
        var element = layui.element;
        element.init();
    });
</script>

</body>
</html>
