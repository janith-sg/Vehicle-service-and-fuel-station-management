package vehicleservicecenter;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/delete_order_servlet")  
public class delete_order_servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String order_id = request.getParameter("order_id");  // Get the order ID
        boolean isTrue;
        
        int orderIdInt = Integer.parseInt(order_id);  // Convert order ID to integer
        isTrue = order_control.deletedata(orderIdInt);  // Call delete function

        if (isTrue) {
            // If deletion is successful, show success message and redirect
            response.getWriter().println("<script>alert('Data Delete Successful'); window.location.href='getAll_servlet';</script>");
        } else {
            // If deletion fails, show error page
            List<order_model> order_details = order_control.getById(order_id);  // Get order details
            request.setAttribute("order_details", order_details);  // Pass details to request
            RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp"); 
            dispatcher.forward(request, response);
        }
    }
}
