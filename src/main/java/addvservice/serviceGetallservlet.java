package addvservice;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// This servlet gets all services and shows them
@WebServlet("/serviceGetallservlet")
public class serviceGetallservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handles GET requests
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get all services from the database
        List<servicemodel> allservices = servicectrl.getAllService();
        
        // Print number of services to the console
        System.out.println("Number of services: " + allservices.size());
        
        // Set all services as a request attribute
        request.setAttribute("allservices", allservices);
        
        // Forward to the JSP page to display services
        RequestDispatcher dispatcher = request.getRequestDispatcher("ServiceDetails.jsp");
        dispatcher.forward(request, response);
    }

    // Handles POST requests (calls doGet)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
