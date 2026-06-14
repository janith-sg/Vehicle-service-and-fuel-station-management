package addfuel;

import java.io.IOException;


import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;




@WebServlet("/updateFuelservlet")
public class updateFuelservlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	
	}
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    String fuel_id = request.getParameter("fuel_id");
	    String fuel_name = request.getParameter("fuel_name");
	    String fuel_description = request.getParameter("fuel_description");
	    String fuel_price = request.getParameter("fuel_price");
	    
	    //  Retrieve all selected suppliers
	    String[] suppliers = request.getParameterValues("supplier[]");
	    String supplier = (suppliers != null) ? String.join(",", suppliers) : "";
	    
	    String status = request.getParameter("status");
		
		boolean isTrue;
		isTrue = fuelctrl.updatedata(fuel_id, fuel_name, fuel_description, fuel_price, supplier, status);

		
		if(isTrue==true)
		{
			List<fuelmodel>fueldetails=fuelctrl.getById(fuel_id);
			request.setAttribute("fueldetails", fueldetails);
			String alertMessage ="data Update Successful";
			response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='fuelGetallservlet'</script>");
			
		}
		
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("vehicleserviceunsuccess.jsp");
		dis2.forward(request, response);
			
		}
	}

}
