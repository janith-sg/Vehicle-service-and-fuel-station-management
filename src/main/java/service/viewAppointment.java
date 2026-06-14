package service;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/viewAppointment")
public class viewAppointment extends HttpServlet {
    private static final long serialVersionUID = 1L;

    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Retrieve the list of all service appointments from the controller.
        List<service_appointment_model> viewappointment = service_appointment_ctrl.getAllappointment();
        
        // Set the retrieved appointment list as a request attribute.
        request.setAttribute("viewappointment", viewappointment);
        
        // Forward the request to the View_service_appointments.jsp page.
        RequestDispatcher dispatcher = request.getRequestDispatcher("View_service_appointments.jsp");
        dispatcher.forward(request, response);
    }
}
