package addfuel;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// Servlet mapped to the URL pattern "/fuelGetallservlet"
@WebServlet("/fuelGetallservlet")
public class fuelGetallservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handles GET requests to retrieve and display all fuel records
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get the list of all fuel records from the controller
        List<fuelmodel> allfuels = fuelctrl.getallFuels();

        // Set the list as a request attribute so it can be accessed in the JSP
        request.setAttribute("allfuels", allfuels);

        // Forward the request to FuelDetails.jsp to display the records
        RequestDispatcher dispatcher = request.getRequestDispatcher("FuelDetails.jsp");
        dispatcher.forward(request, response);
    }

    // Handles POST requests by simply calling doGet (same behavior for GET and POST)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
