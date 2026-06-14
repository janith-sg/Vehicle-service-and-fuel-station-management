package service;

import java.io.IOException;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/insertappServlet")
public class insertappServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    /**
     * Handles POST requests to insert a new service appointment.
     */
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Retrieve appointment details from the request parameters.
        String vehicle_number = request.getParameter("vehicle_number");
        String vehicle_type = request.getParameter("vehicle_type");
        String service_type = request.getParameter("service_type");
        String staff_id = request.getParameter("staff_id");
        String appointment_date = request.getParameter("appointment_date");
        String appointment_time = request.getParameter("appointment_time");
        String description = request.getParameter("description");

        // Insert appointment data using the service controller.
        boolean isTrue = service_appointment_ctrl.insertdata(
                vehicle_number, vehicle_type, service_type, 
                staff_id, appointment_date, appointment_time, description
        );

        // If insertion is successful, show success alert and redirect to view all appointments.
        if (isTrue) {
            String alertMessage = "Data Inserted Successfully";
            response.getWriter().println("<script>alert('" + alertMessage + "');window.location.href='getAllappointment'</script>");
        } 
        // If insertion fails, forward to the error page.
        else {
            RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
            dispatcher.forward(request, response);
        }
    }
}
