package web.servlet.teacher;

import domain.Teacher;
import service.TeacherService;
import service.impl.TeacherServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Date;

@WebServlet("/teacherInfomationUpdateServlet")
public class TeacherInfomationUpdateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");

        String tid = request.getParameter("teacher-id");
        String name = request.getParameter("teacher-name");
        String sex = request.getParameter("teacher-sex");
        String education = request.getParameter("teacher-education");
        String title = request.getParameter("teacher-title");
        String college = request.getParameter("selectCollege");
        String department = request.getParameter("selectDepartment");
        String cclass = request.getParameter("selectClass");

        Teacher updateTeacher = new Teacher();

        // Simple validation
        if (name != null && (name.length() > 20 || name.contains("<"))) {
             request.setAttribute("update_msg","格式错误，请重新提交！"+String.format("%tT",new Date()));
             request.getRequestDispatcher("teacherInfomationServlet").forward(request, response);
             return;
        }

        updateTeacher.setT_id(tid);
        updateTeacher.setT_name(name);
        updateTeacher.setT_sex(sex);
        updateTeacher.setT_education(education);
        updateTeacher.setT_title(title);
        updateTeacher.setT_college(college);
        updateTeacher.setT_department(department);
        updateTeacher.setT_class(cclass);

        TeacherService service = new TeacherServiceImpl();
        service.updateInfo(updateTeacher);

        HttpSession session = request.getSession();
        Teacher t = service.findTeacherById(updateTeacher);
        session.setAttribute("teacher", t);

        request.setAttribute("update_msg", "修改成功！"+String.format("%tT",new Date()));
        request.getRequestDispatcher("teacherInfomationServlet").forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
