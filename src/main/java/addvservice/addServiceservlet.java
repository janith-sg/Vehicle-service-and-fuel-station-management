package addvservice;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// This servlet handles adding a new service
@WebServlet("/addServiceservlet")
public class addServiceservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handles POST requests
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Get service details from the form
        String service_name = request.getParameter("service_name");
        String service_description = request.getParameter("service_description");
        String service_price = request.getParameter("service_price");
        String service_duration = request.getParameter("service_duration");
        String available_since = request.getParameter("available_since");
        
        // Insert data into the database
        boolean isTrue;
        isTrue = servicectrl.insertdata(service_name, service_description, service_price, service_duration, available_since);
        
        // If insert is successful
        if(isTrue == true)
        {
            // Show success alert and redirect to another servlet
            String alertMessage = "data Insert Successful";
            response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='serviceGetallservlet'</script>");
        }
        else {
            // If insert fails, forward to an error page
            RequestDispatcher dis2 = request.getRequestDispatcher("vehicleserviceunsuccess.jsp");
            dis2.forward(request, response);
        }
    }
}
