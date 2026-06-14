package FuelOrderReq;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import FuelOrderReq.FuelOrderReqController;
import FuelOrderReq.FuelOrderReqModel;


@WebServlet("/FuelOrderReqUpdateServlet")
public class FuelOrderReqUpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
      

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id= request.getParameter("id");
		String vehiclenumber= request.getParameter("vehiclenumber");
		String fueltype= request.getParameter("fueltype");
		String quantity= request.getParameter("quantity");
		String mobilenumber= request.getParameter("mobilenumber");
		String paymentmethod= request.getParameter("paymentmethod");
		
		boolean isTrue;
		isTrue = FuelOrderReqController.updatedata(id, vehiclenumber, fueltype, quantity, mobilenumber, paymentmethod);
		
		if(isTrue ==true) {
			List<FuelOrderReqModel>fueldetails=FuelOrderReqController.getById(id);
			request.setAttribute("fueldetails", fueldetails);
			
			String alertMessage = "Data Update Successfull";
			response.getWriter().println("<script> alert('"+alertMessage+"'); window.location.href='FuelOrderReqGetAllServlet'</script>");
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request,response);
		}

		
		
	}

}
