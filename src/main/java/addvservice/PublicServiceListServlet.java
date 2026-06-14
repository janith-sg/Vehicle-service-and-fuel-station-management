package addvservice;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

// This servlet shows the list of public services
@WebServlet("/PublicServiceList")
public class PublicServiceListServlet extends HttpServlet {
    // Handles GET requests
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Get all services from the database
        List<servicemodel> serviceList = servicectrl.getAllService();
        
        // Set the service list as a request attribute
        request.setAttribute("serviceList", serviceList);
        
        // Forward to the JSP page to display the services
        RequestDispatcher dispatcher = request.getRequestDispatcher("public_service_list.jsp");
        dispatcher.forward(request, response);
    }
}
