package addfuel;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

// Servlet mapped to "/insertFuelservlet" for handling fuel data insertion
@WebServlet("/insertFuelservlet")
public class insertFuelservlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handles POST requests for inserting new fuel data
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve form parameters from the request
        String fuel_name = request.getParameter("fuel_name");
        String fuel_description = request.getParameter("fuel_description");
        String fuel_price = request.getParameter("fuel_price");
        String supplier = request.getParameter("supplier");
        String status = request.getParameter("status");

        // Call controller method to insert data into the database
        boolean isTrue = fuelctrl.insertdata(fuel_name, fuel_description, fuel_price, supplier, status);

        if (isTrue) {
            // Success: Show alert and redirect to the fuel list servlet
            String alertMessage = "Data Insert Successful";
            response.getWriter().println("<script>alert('" + alertMessage + "');window.location.href='fuelGetallservlet'</script>");
        } else {
            // Failure: Forward to an error page
            RequestDispatcher dis2 = request.getRequestDispatcher("vehicleserviceunsuccess.jsp");
            dis2.forward(request, response);
        }
    }
}
