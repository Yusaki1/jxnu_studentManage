package web.servlet.teacher;

import domain.CDC;
import domain.Teacher;
import service.CDCService;
import service.impl.CDCServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/teacherInfomationServlet")
public class TeacherInfomationServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        CDCService service = new CDCServiceImpl();
        List<CDC> collegeList = service.findAllCollege();
        List<CDC> departmentList = service.findAllDepartment();
        List<CDC> classList = service.findAllClass();

        request.setAttribute("collegeLists",collegeList);
        request.setAttribute("departmentLists",departmentList);
        request.setAttribute("classLists",classList);
        request.getRequestDispatcher("/WEB-INF/teacher/tInformation.jsp").forward(request,response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request,response);
    }
}
