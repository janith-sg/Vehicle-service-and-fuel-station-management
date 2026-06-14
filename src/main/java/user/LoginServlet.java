package user;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

// Import your controller and model classes
import Admin.AdminCtrl;
import Admin.AdminModel;
import FuelStaff.FuelStaffCtrl;
import FuelStaff.FuelStaffModel;
import ServiceStaff.ServiceStaffCtrl;
import ServiceStaff.ServiceStaffModel;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String userName = request.getParameter("userName");
        String password = request.getParameter("password");
        HttpSession session = request.getSession();

        try {
            // 1. Check Admin
            List<AdminModel> adminLogin = AdminCtrl.loginValidate(userName, password);
            if (adminLogin != null && !adminLogin.isEmpty()) {
                session.setAttribute("role", "admin");
                session.setAttribute("admin", adminLogin.get(0));
                response.sendRedirect("Welcome.jsp");
                return;
            }

            // 2. Check Fuel Staff
            List<FuelStaffModel> fuelLogin = FuelStaffCtrl.loginValidate(userName, password);
            if (fuelLogin != null && !fuelLogin.isEmpty()) {
                session.setAttribute("role", "fuelstaff");
                session.setAttribute("fuelstaff", fuelLogin.get(0));
                response.sendRedirect("Welcomet.jsp");
                return;
            }

            // 3. Check Service Staff
            List<ServiceStaffModel> serviceLogin = ServiceStaffCtrl.loginValidate(userName, password);
            if (serviceLogin != null && !serviceLogin.isEmpty()) {
                session.setAttribute("role", "servicestaff");
                session.setAttribute("servicestaff", serviceLogin.get(0));
                response.sendRedirect("Welcomeb.jsp");
                return;
            }

            // 4. Check Customer/User
            List<UserModel> userLogin = userctrl.loginValidate(userName, password);
            if (userLogin != null && !userLogin.isEmpty()) {
                session.setAttribute("role", "customer");
                session.setAttribute("user", userLogin.get(0));
                response.sendRedirect("CustomerDashboard.jsp");
                return;
            }

            // If none matched
            String alertMessage = "Invalid credentials, please try again";
            response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='login.jsp';</script>");
        } catch (Exception e) {
            e.printStackTrace();
            String alertMessage = "Error during login";
            response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='login.jsp';</script>");
        }
    }
}
