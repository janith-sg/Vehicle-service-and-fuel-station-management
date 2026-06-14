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
import FuelOrderReq.FuelOrderReqController;


@WebServlet("/FuelOrderReqDeleteServlet")
public class FuelOrderReqDeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;



	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
        boolean isTrue = FuelOrderReqController.deletedata(id);
        
        if (isTrue) {
            String alertMessage = "Data Delete Successful";
            response.getWriter().println("<script>alert('" + alertMessage + "');"+" window.location.href='FuelOrderReqGetAllServlet';</script>");
            
        } else {
            List<FuelOrderReqModel> fuelDetails = FuelOrderReqController.getById(id);
            request.setAttribute("fuelDetails", fuelDetails);
            RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
            dispatcher.forward(request, response);
        }
	}
}
