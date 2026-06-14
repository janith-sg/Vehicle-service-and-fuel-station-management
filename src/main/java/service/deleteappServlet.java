package service;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/deleteappServlet")
public class deleteappServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
  
    

	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	   
		 // Retrieve the appointment ID from the request
		String appointment_id =request.getParameter("appointment_id");
		boolean isTrue;
		
		 // Call the delete method from the service controller.
		isTrue=service_appointment_ctrl.deletedata(appointment_id);
		
		 // If deletion is successful, show success alert and redirect.
		if(isTrue == true) {
			String alertMessage ="Data deleted successful";
			response.getWriter().println("<script>alert('"+alertMessage+"');"+"window.location.href='getAllappointment';</script>");
		}
		 // If deletion fails, load the appointment details and forward to the error page.
		else {
			List<service_appointment_model>appointmentdetails=service_appointment_ctrl.getById(appointment_id);
			request.setAttribute("appointmentdetails", appointmentdetails);
			
			// Forwarding request to error page (wrong.jsp).
			RequestDispatcher dispacher=request.getRequestDispatcher("wrong.jsp");
			dispacher.forward(request, response);
		}
	}

}
