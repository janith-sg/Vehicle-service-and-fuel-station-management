package CustomerServiceReq;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/CustomerServiceReqUpdateServlet")
public class CustomerServiceReqUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id= request.getParameter("id");
		String vehiclenumber= request.getParameter("vehiclenumber");
		String vehicletype= request.getParameter("vehicletype");
		String servicetype= request.getParameter("servicetype");
		String additionalnotes= request.getParameter("additionalnotes");
		String mobilenumber= request.getParameter("mobilenumber");
		
		boolean isTrue;
		isTrue = CustomerServiceReqController.updatedata(id, vehiclenumber, vehicletype, servicetype, additionalnotes, mobilenumber);

		
		if(isTrue ==true) {
			List<CustomerServiceReqModel>customerdetails=CustomerServiceReqController.getById(id);
			request.setAttribute("customerdetails", customerdetails);
			
			String alertMessage = "Data Update Successfull";
			response.getWriter().println("<script> alert('"+alertMessage+"');"+"window.location.href='CustomerServiceReqGetAllServlet';</script>");
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request,response);
		}

	}

}
