package web.servlet.cdc;

import domain.CDC;
import service.CDCService;
import service.impl.CDCServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/deleteCDCServlet")
public class DeleteCDCServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        
        String college = request.getParameter("college");
        String department = request.getParameter("department");
        String cclass = request.getParameter("cclass");
        
        if (college != null && department != null && cclass != null) {
            CDC cdc = new CDC();
            cdc.setCollege(college);
            cdc.setDepartment(department);
            cdc.setCclass(cclass);

            CDCService service = new CDCServiceImpl();
            service.deleteCDC(cdc);
        }
        
        // Redirect back to the list page
        response.sendRedirect(request.getContextPath() + "/cdcListServlet");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
