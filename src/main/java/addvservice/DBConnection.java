package addvservice;

import java.sql.Connection;
import java.sql.DriverManager;

// Handles database connection setup
public class DBConnection {
    
    // Database credentials and URL
    private static String url = "jdbc:mysql://localhost:3306/vehicleservicecenter";
    private static String user = "root";
    private static String pass = "Induja@5600";
    
    // Connection object
    private static Connection con;
    
    // Creates or returns existing database connection
    public static Connection getConnection() {
        try {
            // Load MySQL JDBC driver
            Class.forName("com.mysql.jdbc.Driver");
            
            // Establish connection using credentials
            con = DriverManager.getConnection(url, user, pass);
        }
        catch (Exception e) {
            System.out.println("Database Not Connect !");
        }
        
        return con;
    }
}
