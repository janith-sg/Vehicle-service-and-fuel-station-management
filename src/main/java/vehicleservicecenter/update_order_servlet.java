package vehicleservicecenter;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/update_order_servlet")  
public class update_order_servlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get parameters 
        String order_id = request.getParameter("order_id");
        String oder_date = request.getParameter("order_date");
        String fuel_type = request.getParameter("fuel_type");
        String oder_quentity = request.getParameter("oder_quentity");
        String delevery_date = request.getParameter("delevery_date");
        String oder_status = request.getParameter("order_status");

        boolean isTrue;
        
        // Call update method 
        isTrue = order_control.update_order(order_id, oder_date, fuel_type, oder_quentity, delevery_date, oder_status);

        if (isTrue) {
            // If update is successful, get updated order and show success message
            List<order_model> order = order_control.getById(order_id);
            request.setAttribute("order", order);  // Pass updated order to JSP
            
            String alertMessage = "Data Update Successful";
            response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='getAll_servlet'</script>");
        } else {
            // If update fails, goes to error page
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }
    }
}
