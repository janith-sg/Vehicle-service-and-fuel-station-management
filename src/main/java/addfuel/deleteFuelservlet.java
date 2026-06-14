package addfuel;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// Servlet annotation to map this servlet to the URL pattern "/deleteFuelservlet"
@WebServlet("/deleteFuelservlet")
public class deleteFuelservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handles GET requests (currently does nothing)
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    // Handles POST requests for deleting fuel data
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Retrieve the 'fuel_id' parameter from the request
        String fuel_id = request.getParameter("fuel_id");
        boolean isTrue;

        // Call the controller method to delete the fuel data by ID
        isTrue = fuelctrl.deletedata(fuel_id);

        // If delete is successful
        if (isTrue == true) {
            // Show a JavaScript alert and redirect to the servlet that lists all fuel entries
            String alertMessage = "Data Delete Successful";
            response.getWriter().println("<script>alert('" + alertMessage + "');" +
                                        "window.location.href='fuelGetallservlet';</script>");
        } else {
            // If delete fails, get the fuel details by ID
            List<fuelmodel> fueldetails = fuelctrl.getById(fuel_id);

            // Set the fuel details as a request attribute
            request.setAttribute("fueldetails", fueldetails);

            // Forward the request to the "vehicleserviceunsuccess.jsp" page
            RequestDispatcher dispatcher = request.getRequestDispatcher("vehicleserviceunsuccess.jsp");
            dispatcher.forward(request, response);
        }
    }
}
