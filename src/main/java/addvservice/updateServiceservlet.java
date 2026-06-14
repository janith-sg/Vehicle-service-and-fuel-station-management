package addvservice;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// This servlet handles service updates
@WebServlet("/updateServiceservlet")
public class updateServiceservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // GET requests not used here (empty)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    // Handle POST requests
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get form data
        String service_id = request.getParameter("service_id");
        String service_name = request.getParameter("service_name");
        String service_description = request.getParameter("service_description");
        String service_price = request.getParameter("service_price");
        String service_duration = request.getParameter("service_duration");
        String available_since = request.getParameter("available_since");
        
        // Try to update the service
        boolean isTrue;
        isTrue = servicectrl.updatedata(service_id, service_name, service_description, service_price, service_duration, available_since);
        
        if(isTrue == true) {
            // If update succeeds: get updated data and show success alert
            List<servicemodel> servicedetails = servicectrl.getById(service_id);
            request.setAttribute("servicedetails", servicedetails);
            
            String alertMessage = "data Update Successful";
            response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='serviceGetallservlet'</script>");
        } else {
            // If update fails: go to error page
            RequestDispatcher dis2 = request.getRequestDispatcher("vehicleserviceunsuccess.jsp");
            dis2.forward(request, response);
        }
    }
}
