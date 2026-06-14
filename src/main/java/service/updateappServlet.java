package service;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

//Servlet implementation for updating an existing service appointment.
 
@WebServlet("/updateappServlet")
public class updateappServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Handles GET requests (not used here).
      protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // No operation for GET requests in this servlet.
    }

    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Retrieve appointment details from request parameters.
        String id = request.getParameter("appointment_id");
        String vehicle_number = request.getParameter("vehicle_number");
        String vehicle_type = request.getParameter("vehicle_type");
        String service_type = request.getParameter("service_type");
        String staff_id = request.getParameter("staff_id");
        String appointment_date = request.getParameter("appointment_date");
        String appointment_time = request.getParameter("appointment_time");
        String description = request.getParameter("description");

        // Convert appointment ID to integer.
        int appointment_id = Integer.parseInt(id);

        // Call the controller method to update appointment data.
        boolean isTrue = service_appointment_ctrl.updatedata(
            appointment_id, vehicle_number, vehicle_type, 
            service_type, staff_id, appointment_date, 
            appointment_time, description
        );

        // If update is successful, show success message and redirect to view all appointments.
        if (isTrue) {
            List<service_appointment_model> appointdetails = service_appointment_ctrl.getById(id);
            request.setAttribute("appointdetails", appointdetails);
            String alertMessage = "Data Update Successful";
            response.getWriter().println("<script>alert('" + alertMessage + "');window.location.href='getAllappointment'</script>");
        } 
        // If update fails, redirect to the error page.
        else {
            RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
            dispatcher.forward(request, response);
        }
    }
}
