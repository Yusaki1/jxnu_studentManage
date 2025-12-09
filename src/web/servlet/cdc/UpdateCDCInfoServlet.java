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
import java.util.Date;

@WebServlet("/updateCDCInfoServlet")
public class UpdateCDCInfoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        
        String oldCollege = request.getParameter("oldCollege");
        String oldDepartment = request.getParameter("oldDepartment");
        String oldClass = request.getParameter("oldClass");
        
        String college = request.getParameter("college");
        String department = request.getParameter("department");
        String cclass = request.getParameter("cclass");
        
        if (college == null || college.trim().isEmpty() || 
            department == null || department.trim().isEmpty() || 
            cclass == null || cclass.trim().isEmpty()) {
            request.setAttribute("update_msg", "信息不完整，请重新修改！" + String.format("%tT", new Date()));
            // Forward back to update page with submitted values to preserve them
            CDC cdc = new CDC();
            cdc.setCollege(oldCollege);
            cdc.setDepartment(oldDepartment);
            cdc.setCclass(oldClass);
            request.setAttribute("cdc", cdc);
            request.getRequestDispatcher("/WEB-INF/admin/updateCDC.jsp").forward(request, response);
            return;
        }

        CDC oldCDC = new CDC();
        oldCDC.setCollege(oldCollege);
        oldCDC.setDepartment(oldDepartment);
        oldCDC.setCclass(oldClass);
        
        CDC newCDC = new CDC();
        newCDC.setCollege(college);
        newCDC.setDepartment(department);
        newCDC.setCclass(cclass);

        CDCService service = new CDCServiceImpl();
        
        try {
            service.updateCDC(oldCDC, newCDC);
            // On success, redirect to list page
            response.sendRedirect(request.getContextPath() + "/cdcListServlet");
        } catch (Exception e) {
             e.printStackTrace();
             request.setAttribute("update_msg", "修改失败：" + e.getMessage());
             request.setAttribute("cdc", oldCDC); // Restore old values for display
             request.getRequestDispatcher("/WEB-INF/admin/updateCDC.jsp").forward(request, response);
        }
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
