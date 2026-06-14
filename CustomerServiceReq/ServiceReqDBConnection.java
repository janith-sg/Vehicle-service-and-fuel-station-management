package CustomerServiceReq;

import java.sql.Connection;
import java.sql.DriverManager;

public class ServiceReqDBConnection {
	
	private static String url = "jdbc:mysql://localhost:3306/customerservicereq";
	private static String user = "root";
	private static String pass = "1111";
	private static Connection con;
	
	public static Connection getConnection () {
		try {
			Class.forName("com.mysql.jdbc.Driver");
			con = DriverManager.getConnection(url,user,pass);
		}
		catch(Exception e) {
			System.out.println("Database Not connect !");
		}
		return con;
	}
}
