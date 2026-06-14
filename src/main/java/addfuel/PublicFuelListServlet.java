package addfuel;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;

@WebServlet("/PublicFuelListServlet")
public class PublicFuelListServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<fuelmodel> fuelList = fuelctrl.getallFuels();
        request.setAttribute("fuelList", fuelList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("public_fuel_list.jsp");
        dispatcher.forward(request, response);
    }
}
