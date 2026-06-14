package addvservice;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

// This class controls service database operations
public class servicectrl {
    
    // Database variables
    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // Insert data into the database
    public static boolean insertdata(String service_name, String service_description, String service_price,
            String service_duration, String available_since) {
        boolean isSuccess = false;
        try {
            // Connect to the database
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            // SQL insert statement
            String sql = "insert into vehicle_service values(0,'" + service_name + "','" + service_description + "','" + service_price + "','" + service_duration + "','" + available_since + "')";
            int rs = stmt.executeUpdate(sql);

            // Check if insert was successful
            if (rs > 0) {
                isSuccess = true;
            } else {
                isSuccess = false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    // Get service by ID
    public static List<servicemodel> getById(String service_Id) {
        int convertedID = Integer.parseInt(service_Id);
        ArrayList<servicemodel> service = new ArrayList<>();

        try {
            // Connect to the database
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            // SQL select statement
            String sql = "select * from vehicle_service where service_id '" + convertedID + "'";

            rs = stmt.executeQuery(sql);

            // Get data from result set
            while (rs.next()) {
                int service_id = rs.getInt(1);
                String service_name = rs.getString(2);
                String service_description = rs.getString(3);
                int service_price = rs.getInt(4);
                String service_duration = rs.getString(5);
                String available_since = rs.getString(6);

                // Create a new servicemodel object
                servicemodel sk = new servicemodel(service_id, service_name, service_description, service_price, service_duration, available_since);
                service.add(sk);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return service;
    }

    // Get all services
    public static List<servicemodel> getAllService() {
        ArrayList<servicemodel> services = new ArrayList<>();

        try {
            // Connect to the database
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            // SQL select statement
            String sql = "select * from vehicle_service ";

            rs = stmt.executeQuery(sql);

            // Get data from result set
            while (rs.next()) {
                int service_id = rs.getInt(1);
                String service_name = rs.getString(2);
                String service_description = rs.getString(3);
                int service_price = rs.getInt(4);
                String service_duration = rs.getString(5);
                String available_since = rs.getString(6);

                // Create a new servicemodel object
                servicemodel sk = new servicemodel(service_id, service_name, service_description, service_price, service_duration, available_since);
                services.add(sk);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return services;
    }

    // Update service data
    public static boolean updatedata(String service_id, String service_name, String service_description, String service_price,
            String service_duration, String available_since) {
        try {
            // Connect to the database
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            // SQL update statement
            String sql = "update vehicle_service set service_name='" + service_name + "',service_description='" + service_description + "',service_price='" + service_price + "',service_duration='" + service_duration + "',available_since='" + available_since + "'" +
                    "where service_id='" + service_id + "'";

            int rs = stmt.executeUpdate(sql);

            // Check if update was successful
            if (rs > 0) {
                isSuccess = true;
            } else {
                isSuccess = false;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    // Delete service data
    public static boolean deletedata(String service_id) {
        int convID = Integer.parseInt(service_id);
        try {
            // Connect to the database
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            // SQL delete statement
            String sql = "delete from vehicle_service where service_id='" + convID + "'";
            int rs = stmt.executeUpdate(sql);

            // Check if delete was successful
            if (rs > 0) {
                isSuccess = true;
            } else {
                isSuccess = false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

}
