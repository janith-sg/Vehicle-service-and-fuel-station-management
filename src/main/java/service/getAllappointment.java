package service;

import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/getAllappointment")
public class getAllappointment extends HttpServlet {
    private static final long serialVersionUID = 1L;

  
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve all service appointments using the service controller.
        List<service_appointment_model> appointments = service_appointment_ctrl.getAllappointment();
        
        // Set the retrieved appointments list as a request attribute.
        request.setAttribute("appointments", appointments);
        
        // Forward the request to the JSP page for displaying the appointments.
        RequestDispatcher dispatcher = request.getRequestDispatcher("dispay_appoint.jsp");
        dispatcher.forward(request, response);
    }

   
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
