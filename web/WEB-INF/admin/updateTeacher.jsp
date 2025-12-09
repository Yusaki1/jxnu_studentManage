<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>修改教师信息</title>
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
                <a href="">教师管理</a>
                <a><cite>修改教师信息</cite></a>
            </span>
            <form class="layui-form" action="${pageContext.request.contextPath}/updateTeacherInfoServlet" style="padding-top: 50px" method="post">
                <div class="layui-form-item">
                    <label class="layui-form-label">工号</label>
                    <div class="layui-input-block">
                        <input type="text" readonly="readonly" name="teacher-id" value="${teacher.t_id}" autocomplete="off" class="layui-input">
                    </div>
                </div>
                <div class="layui-form-item">
                    <label class="layui-form-label">学院</label>
                    <div class="layui-input-block">
                        <select name="selectCollege" lay-filter="selectCollege">
                            <option value="">请选择学院</option>
                            <c:forEach items="${collegeLists}" var="collegeList">
                                <option value="${collegeList.college}">${collegeList.college}</option>
                            </c:forEach>
                        </select>
                    </div>
                </div>
                <div class="layui-form-item">
                    <label class="layui-form-label">系别</label>
                    <div class="layui-input-block">
                        <select name="selectDepartment" lay-search lay-filter="selectDepartment">
                                <option value="">请选择系别</option>
                        </select>
                    </div>
                </div>
                <div class="layui-form-item">
                    <label class="layui-form-label">班级</label>
                    <div class="layui-input-block">
                        <select name="selectClass" lay-search>
                            <option value="">请选择班级</option>
                        </select>
                    </div>
                </div>
                <div class="layui-form-item">
                    <label class="layui-form-label">姓名</label>
                    <div class="layui-input-block">
                        <input type="text" name="teacher-name" id="teacher-name" value="${teacher.t_name}" placeholder="" autocomplete="off" class="layui-input">
                    </div>
                </div>
                <div class="layui-form-item">

                </div>
                <div class="layui-form-item">
                    <div class="layui-inline">
                        <label class="layui-form-label">性别</label>
                        <div class="layui-input-block">
                            <input type="radio" name="teacher-sex" id="idsex" value="男" title="男">
                            <input type="radio" name="teacher-sex" id="idsex2" value="女" title="女">
                        </div>
                    </div>
                    <div class="layui-inline">
                        <label class="layui-form-label">文化程度</label>
                        <div class="layui-input-block">
                            <input type="text" name="teacher-education" id="teacher-education" value="${teacher.t_education}" placeholder="" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                    <div class="layui-inline">
                        <label class="layui-form-label">职称</label>
                        <div class="layui-input-block">
                            <input type="text" name="teacher-title" id="teacher-title" value="${teacher.t_title}" placeholder="" autocomplete="off" class="layui-input">
                        </div>
                    </div>
                </div>

                <div class="layui-form-item">
                    <div class="layui-input-block">
                        <button class="layui-btn" lay-submit lay-filter="formDemo">修改</button>
                        <button class="layui-btn layui-btn-primary" id="inforeset">重置</button>
                        <span style="padding-left: 20px;">${update_msg}</span>
                    </div>
                </div>
            </form>
            <jsp:include page="/footer.jsp"></jsp:include>
        </div>
    </div>
</div>


<script type="text/javascript">
    $("#nav li:nth-child(3) dl dd:nth-child(2)").addClass("layui-this");
    $("#nav li:nth-child(3)").addClass("layui-nav-itemed");
    $("#hidden-update2").removeAttr("hidden");
</script>
<script>
    //JavaScript代码区域
    layui.use('element', function(){
        var element = layui.element;
        element.init();
    });
</script>

<script>
    //Demo
    layui.use(['form', 'jquery'], function(){
        var form = layui.form;
        var $ = layui.jquery;

        // Initial values from server-side
        var initCollege = "${teacher.t_college}";
        var initDepartment = "${teacher.t_department}";
        var initClass = "${teacher.t_class}";

        // Set initial college
        if(initCollege){
             $('select[name="selectCollege"]').val(initCollege);
             form.render('select');

             // Load departments for this college
             $.get("${pageContext.request.contextPath}/getCDCInfoServlet", {action:"getDepartments", college:initCollege}, function(res){
                $.each(res, function(index, item){
                    // Append option
                    var option = new Option(item, item);
                    // Select if matches initial
                    if(item === initDepartment){
                        option.selected = true;
                    }
                    $('select[name="selectDepartment"]').append(option);
                });
                form.render('select');

                // Load classes if department exists
                if(initDepartment){
                    $.get("${pageContext.request.contextPath}/getCDCInfoServlet", {action:"getClasses", college:initCollege, department:initDepartment}, function(res){
                         $.each(res, function(index, item){
                            var option = new Option(item, item);
                            if(item === initClass){
                                option.selected = true;
                            }
                            $('select[name="selectClass"]').append(option);
                         });
                         form.render('select');
                    });
                }
             });
        }

        form.on('select(selectCollege)', function(data){
            var college = data.value;
            $('select[name="selectDepartment"]').html('<option value="">请选择系别</option>');
            $('select[name="selectClass"]').html('<option value="">请选择班级</option>');
            form.render('select');

            if(college){
                $.get("${pageContext.request.contextPath}/getCDCInfoServlet", {action:"getDepartments", college:college}, function(res){
                    $.each(res, function(index, item){
                        $('select[name="selectDepartment"]').append(new Option(item, item));
                    });
                    form.render('select');
                });
            }
        });

        form.on('select(selectDepartment)', function(data){
            var department = data.value;
            var college = $('select[name="selectCollege"]').val();
            $('select[name="selectClass"]').html('<option value="">请选择班级</option>');
            form.render('select');

            if(department && college){
                $.get("${pageContext.request.contextPath}/getCDCInfoServlet", {action:"getClasses", college:college, department:department}, function(res){
                    $.each(res, function(index, item){
                        $('select[name="selectClass"]').append(new Option(item, item));
                    });
                    form.render('select');
                });
            }
        });
    });
</script>
<script>
    var sex = "${teacher.t_sex}";
    if (sex == '男') {
        $("#idsex").attr("checked","checked");
        $("#idsex2").removeAttr("checked");
    } else if (sex == '女') {
        $("#idsex2").attr("checked","checked");
        $("#idsex").removeAttr("checked");
    }else{
        $("#idsex").removeAttr("checked");
        $("#idsex2").removeAttr("checked");
    }
</script>
<script type="text/javascript">
    $(function () {
        $('#inforeset').bind('click',function () {
            $("#idsex").removeAttr("checked");
            $("#idsex2").removeAttr("checked");
            $("#teacher-name").val("");
            $("#teacher-education").val("");
            $("#teacher-title").val("");
            alert("已重置！");
        });
    });
</script>

</body>
</html>


