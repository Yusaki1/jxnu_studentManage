<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>修改公告</title>
    <link rel="stylesheet" href="./css/layui.css">
    <link rel="stylesheet" href="./css/style.css">
    <script src="./layui.js"></script>
    <script src="https://cdn.bootcss.com/jquery/3.2.1/jquery.min.js"></script>
    <style type="text/css">
        .input-block {
            margin-left: 0px;
            min-height: 36px;
        }
        #addnotifybutton {
            text-align: center;
        }
        .layui-btn {
            width: 30%;
        }
    </style>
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
                <a>管理员</a>
                <a>系统管理</a>
                <a><cite>修改公告</cite></a>
            </span>
            <p> &nbsp;</p>
            <form action="${pageContext.request.contextPath}/updateNotifyInfoServlet" method="post">
                <input type="hidden" name="id" value="${notify.id}">
                <div class="input-block">
                    <textarea name="notifyInfo" placeholder="请输入内容" class="layui-textarea" required lay-verify="required">${notify.notifyInfo}</textarea>
                    <p>
                </div>
                <div id="addnotifybutton">
                    <button type="submit" class="layui-btn">修改</button>
                </div>
            </form>
            <jsp:include page="/footer.jsp"></jsp:include>
        </div>
    </div>
</div>

<script type="text/javascript">
    $("#nav li:nth-child(5) dl dd:nth-child(2)").addClass("layui-this");
    $("#nav li:nth-child(5)").addClass("layui-nav-itemed");
</script>
<script>
    layui.use('element', function(){
        var element = layui.element;
        element.init();
    });
</script>

</body>
</html>
