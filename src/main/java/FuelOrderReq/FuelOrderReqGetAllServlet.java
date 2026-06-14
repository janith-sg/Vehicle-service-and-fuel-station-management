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


@WebServlet("/FuelOrderReqGetAllServlet")
public class FuelOrderReqGetAllServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException{
		List<FuelOrderReqModel>	allfuels = FuelOrderReqController.getAllfuel();
		request.setAttribute("allfuels",allfuels);
		
		RequestDispatcher dispatcher = request.getRequestDispatcher("FuelOrderReqDetails.jsp");
		dispatcher.forward(request,response);
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		doGet(request,response);
	}

}
