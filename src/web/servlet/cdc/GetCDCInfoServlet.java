package web.servlet.cdc;

import com.fasterxml.jackson.databind.ObjectMapper;
import service.CDCService;
import service.impl.CDCServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/getCDCInfoServlet")
public class GetCDCInfoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        response.setContentType("application/json;charset=utf-8");

        String action = request.getParameter("action");
        CDCService service = new CDCServiceImpl();
        ObjectMapper mapper = new ObjectMapper();

        if ("getDepartments".equals(action)) {
            String college = request.getParameter("college");
            List<String> departments = service.findDepartmentsByCollege(college);
            mapper.writeValue(response.getWriter(), departments);
        } else if ("getClasses".equals(action)) {
            String college = request.getParameter("college");
            String department = request.getParameter("department");
            List<String> classes = service.findClassesByCollegeAndDepartment(college, department);
            mapper.writeValue(response.getWriter(), classes);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
