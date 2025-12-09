package web.servlet.notify;

import domain.Notify;
import service.NotifyService;
import service.impl.NotifyServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/updateNotifyInfoServlet")
public class UpdateNotifyInfoServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("utf-8");
        
        String id = request.getParameter("id");
        String notifyInfo = request.getParameter("notifyInfo");
        
        Notify notify = new Notify();
        notify.setId(id);
        notify.setNotifyInfo(notifyInfo);
        
        // Update date to current time
        Date d = new Date();
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        notify.setNotifyDate(sdf.format(d));
        
        NotifyService service = new NotifyServiceImpl();
        service.updateNotify(notify);
        
        response.sendRedirect(request.getContextPath() + "/notifyListServlet");
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doPost(request, response);
    }
}
