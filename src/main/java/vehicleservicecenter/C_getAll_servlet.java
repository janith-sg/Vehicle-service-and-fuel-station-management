package vehicleservicecenter;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/C_getAll_servlet")  //mapping of servlet
public class C_getAll_servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handle GET requests
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get all orders
        List<order_model> allorders = order_control.C_getAllorder();  

        // Store orders in request
        request.setAttribute("allorders", allorders);

        // Forward to JSP for display
        RequestDispatcher dispatcher = request.getRequestDispatcher("C_order_display.jsp");
        dispatcher.forward(request, response);
    }

    // Handles POST requests 
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}