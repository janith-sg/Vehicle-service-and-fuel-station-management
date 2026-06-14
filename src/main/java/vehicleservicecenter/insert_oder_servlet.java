package vehicleservicecenter;

import java.io.IOException;
import java.sql.Date;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/insert_oder_servlet")
public class insert_oder_servlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
 
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get parameters from form
        String oder_date = request.getParameter("order_date");
        String fuel_type = request.getParameter("fuel_type"); 
        String oder_quentity = request.getParameter("order_quentity");
        String delevery_date = request.getParameter("delevery_date");
        String oder_status = request.getParameter("order_status");

        boolean isTrue = false;

        try {
            // Convert data types
            int orderQuantity = Integer.parseInt(oder_quentity); 
            Date sqlOrderDate = Date.valueOf(oder_date); 
            Date sqlDeliveryDate = Date.valueOf(delevery_date);

            // Call the insert function
            isTrue = order_control.insertdata(sqlOrderDate, fuel_type, orderQuantity, sqlDeliveryDate, oder_status);

        } catch (Exception e) {
            e.printStackTrace();
            isTrue = false;
        }

        if (isTrue) {
            String alertMessage = "Data Insert Successful";
            response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='getAll_servlet'</script>");
        } else {
            RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
            dis2.forward(request, response);
        }
    }

}
