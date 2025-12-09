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

@WebServlet("/addCDCInfoServlet")
public class AddCDCInfoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        
        String college = request.getParameter("college");
        String department = request.getParameter("department");
        String cclass = request.getParameter("cclass");
        
        // Simple validation
        if (college == null || college.trim().isEmpty() || 
            department == null || department.trim().isEmpty() || 
            cclass == null || cclass.trim().isEmpty()) {
            request.setAttribute("update_msg", "信息不完整，请重新添加！" + String.format("%tT", new Date()));
            request.getRequestDispatcher("addCDCServlet").forward(request, response);
            return;
        }

        CDC cdc = new CDC();
        cdc.setCollege(college);
        cdc.setDepartment(department);
        cdc.setCclass(cclass);

        CDCService service = new CDCServiceImpl();
        // Note: Currently we don't have a check for existing CDC in the service/dao explicitly 
        // other than maybe a unique constraint in DB or just inserting it. 
        // AddStudentInfoServlet checks for existence. 
        // Since we don't have a findCDC(cdc) method readily available that returns exact match 
        // (findAll returns list), we might just try to add. 
        // If it's a duplicate, it might throw exception or just work depending on DB.
        // For now, let's just add.
        
        try {
            service.addCDC(cdc);
            request.setAttribute("update_msg", "添加成功！" + String.format("%tT", new Date()));
        } catch (Exception e) {
             e.printStackTrace();
             request.setAttribute("update_msg", "添加失败：" + e.getMessage());
        }
        
        request.getRequestDispatcher("addCDCServlet").forward(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
