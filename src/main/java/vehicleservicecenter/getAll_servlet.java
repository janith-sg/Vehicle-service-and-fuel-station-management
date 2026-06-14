package vehicleservicecenter;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/getAll_servlet")  
public class getAll_servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        //Get order from the database
        List<order_model> allorders = order_control.getAllorder();  

        //Store the orders in the request for use in the JSP
        request.setAttribute("allorders", allorders);

        //Forward the request to the order display JSP page
        RequestDispatcher dispatcher = request.getRequestDispatcher("order_display.jsp");
        dispatcher.forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        doGet(request, response);
    }
}
