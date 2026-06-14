package addvservice;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// This servlet handles deleting a service
@WebServlet("/deleteServiceservlet")
public class deleteServiceservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handles GET requests (currently empty)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    // Handles POST requests
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Get the service ID from the form
        String service_id = request.getParameter("service_id");
        
        // Try to delete the service
        boolean isTrue;
        isTrue = servicectrl.deletedata(service_id);
        
        // If delete is successful
        if(isTrue == true) {
            // Show success alert and redirect to another servlet
            String alertMessage = "Data Delete Successful";
            response.getWriter().println("<script>alert('"+alertMessage+"');"+"window.location.href='serviceGetallservlet';</script>");
        } else {
            // If delete fails, get service details
            List<servicemodel> servicedetails = servicectrl.getById(service_id);
            
            // Set service details as a request attribute
            request.setAttribute("servicedetails", servicedetails);
            
            // Forward to error page
            RequestDispatcher dispatcher = request.getRequestDispatcher("vehicleserviceunsuccess.jsp");
            dispatcher.forward(request, response);
        }
    }
}
