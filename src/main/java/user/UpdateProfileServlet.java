package user;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;




@WebServlet("/UpdateProfileServlet")
public class UpdateProfileServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
   
  
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    String id = request.getParameter("id");
	    String name = request.getParameter("name");
	    String gmail = request.getParameter("gmail");
	    String userName = request.getParameter("userName");
	    String password = request.getParameter("password");
	    String phone = request.getParameter("phone");
	    
	    boolean isTrue = userctrl.updateprofile(id, name, gmail, userName, password, phone);

	    if(isTrue==true)
	    {
	        List<UserModel> userdetails = userctrl.getById(id);
	        if (userdetails != null && !userdetails.isEmpty()) {
	            // THIS LINE updates the session with the new user info:
	            request.getSession().setAttribute("user", userdetails.get(0));
	        }
	        String alertMessage ="data Update Successful";
	        response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='ProfileServlet'</script>");
	    }
	    else {
	        RequestDispatcher dis2 = request.getRequestDispatcher("vehicleserviceunsuccess.jsp");
	        dis2.forward(request, response);
	    }
	}
}


