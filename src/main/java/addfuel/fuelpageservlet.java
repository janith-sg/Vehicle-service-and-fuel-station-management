package addfuel;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/fuelpageservlet")
public class fuelpageservlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Get fuel types from database using controller
        List<fuelmodel> fuelTypes = fuelctrl.getallFuels();
        
        // Set as attribute to pass to JSP
        request.setAttribute("fueltypes", fuelTypes);
        
        // Forward to JSP view
        RequestDispatcher dispatcher = request.getRequestDispatcher("fuelpage.jsp");
        dispatcher.forward(request, response);
    }
}
