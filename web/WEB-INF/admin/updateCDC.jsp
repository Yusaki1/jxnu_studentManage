<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>修改学院专业</title>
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
                <a><cite>修改学院专业</cite></a>
            </span>
            <form class="layui-form" action="${pageContext.request.contextPath}/updateCDCInfoServlet" style="padding-top: 50px" method="post">
                <input type="hidden" name="oldCollege" value="${cdc.college}">
                <input type="hidden" name="oldDepartment" value="${cdc.department}">
                <input type="hidden" name="oldClass" value="${cdc.cclass}">
                
                <div class="layui-form-item">
                    <label class="layui-form-label">学院</label>
                    <div class="layui-input-block">
                        <input type="text" name="college" required lay-verify="required" placeholder="请输入学院名称" autocomplete="off" class="layui-input" value="${cdc.college}">
                    </div>
                </div>
                <div class="layui-form-item">
                    <label class="layui-form-label">专业</label>
                    <div class="layui-input-block">
                        <input type="text" name="department" required lay-verify="required" placeholder="请输入专业名称" autocomplete="off" class="layui-input" value="${cdc.department}">
                    </div>
                </div>
                <div class="layui-form-item">
                    <label class="layui-form-label">班级</label>
                    <div class="layui-input-block">
                        <input type="text" name="cclass" required lay-verify="required" placeholder="请输入班级名称" autocomplete="off" class="layui-input" value="${cdc.cclass}">
                    </div>
                </div>

                <div class="layui-form-item">
                    <div class="layui-input-block">
                        <button class="layui-btn" lay-submit lay-filter="formDemo">确认修改</button>
                        <button type="button" class="layui-btn layui-btn-primary" onclick="history.back()">返回</button>
                    </div>
                </div>
            </form>
            <div style="padding-left: 110px;color: red;font-size: 16px">
                ${update_msg}
            </div>
            <jsp:include page="/footer.jsp"></jsp:include>
        </div>
    </div>
</div>
<script type="text/javascript">
    $("#nav li:nth-child(4) dl dd:nth-child(1)").addClass("layui-this");
    $("#nav li:nth-child(4)").addClass("layui-nav-itemed");
</script>
<script>
    //JavaScript代码区域
    layui.use('element', function(){
        var element = layui.element;
        element.init();
    });
    layui.use('form', function(){
        var form = layui.form;
    });
</script>
</body>
</html>
