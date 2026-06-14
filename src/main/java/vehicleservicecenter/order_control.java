package vehicleservicecenter;

import java.sql.Date;


import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class order_control {

	//connect DB
	private static boolean isSuccess;
	private static Connection con=null;
	private static Statement stmt=null;
	private static ResultSet rs=null;
	
	//insert data function
	public static boolean insertdata(Date order_date, String fuel_type, int order_quantity, Date delivery_date, String order_status) {
	    boolean isSuccess = false;

	    try {
	        // DB Connection
	        con = DBcon.getConnection();
	        stmt = con.createStatement();

	        // SQL query
	        String sql = "INSERT INTO fuel_order VALUES (0, '" + order_date + "', '" + fuel_type + "', " + order_quantity + ", '" + delivery_date + "', '" + order_status + "')";
	        
	        int rs = stmt.executeUpdate(sql);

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
	
	//getbyid function 
	
	public static List<order_model> getById(String id) {
        int convertedID = Integer.parseInt(id);
        ArrayList<order_model> order = new ArrayList<>();

        try {
            // DB connection
            con = DBcon.getConnection();
            stmt = con.createStatement();

            // SQL query
            String sql = "SELECT * FROM fuel_order WHERE order_id = " + convertedID;
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int order_id = rs.getInt(1);
                Date order_date = rs.getDate(2);
                String fuel_type = rs.getString(3);
                int order_quantity = rs.getInt(4);
                Date delivery_date = rs.getDate(5);
                String order_status = rs.getString(6);

                order_model ord = new order_model(order_id, order_date, fuel_type, order_quantity, delivery_date, order_status);
                order.add(ord);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return order;
    }
	
	//getall data
	public static List<order_model> getAllorder(){
        ArrayList<order_model> orders = new ArrayList<>();
        
        try {
            // DB connection
            con = DBcon.getConnection();
            stmt = con.createStatement();

            // SQL query
            String sql = "SELECT * FROM fuel_order" ;
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int order_id = rs.getInt(1);
                Date order_date = rs.getDate(2);
                String fuel_type = rs.getString(3);
                int order_quantity = rs.getInt(4);
                Date delivery_date = rs.getDate(5);
                String order_status = rs.getString(6);

                order_model ord = new order_model(order_id, order_date, fuel_type, order_quantity, delivery_date, order_status);
                orders.add(ord);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
	}
	
	
	//update function
	public static boolean update_order(String order_id, String oder_date, String fuel_type, String oder_quentity, String delevery_date, String oder_status) {
        // Initialize local variable instead of using class variable
        try {
            con = DBcon.getConnection();
            stmt = con.createStatement();

            String sql = "UPDATE fuel_order SET oder_date = '" + oder_date + "', fuel_type = '" + fuel_type + 
                         "', oder_quentity = " + oder_quentity + ", delevery_date = '" + delevery_date + 
                         "', oder_status = '" + oder_status + "' WHERE order_id = " + order_id;

            
            int rs = stmt.executeUpdate(sql);
            
            
            if(rs > 0) {
                isSuccess = true;
            } else {
                isSuccess = false;
            }

        } 
        catch (Exception e) {
            e.printStackTrace();
        } 
            
        return isSuccess;
    }

	
	//Delete function
	public static boolean deletedata(int order_id) {
	    boolean isSuccess = false;  // Declare isSuccess variable
	    
	    try {
	        // Db connection
	        con = DBcon.getConnection();
	        stmt = con.createStatement();
	        
	        // SQL query
	        String sql = "DELETE FROM fuel_order WHERE order_id = " + order_id;
	        
	        // Execute update and check result
	        int rs = stmt.executeUpdate(sql);
	        
	        // Check if any rows were affected
	        if (rs > 0) {
	            isSuccess = true;
	        } else {
	            isSuccess = false;
	        }
	        
	    } catch (Exception e) {
	        e.printStackTrace();  // Print the exception if any
	    }
	    
	    return isSuccess;  // Return whether deletion was successful or not
	}
	
	
	//C_getall data
	public static List<order_model> C_getAllorder(){
        ArrayList<order_model> orders = new ArrayList<>();
        
        try {
            // DB connection
            con = DBcon.getConnection();
            stmt = con.createStatement();

            // SQL query
            String sql = "SELECT * FROM fuel_order" ;
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int order_id = rs.getInt(1);
                Date order_date = rs.getDate(2);
                String fuel_type = rs.getString(3);
                int order_quantity = rs.getInt(4);
                Date delivery_date = rs.getDate(5);
                String order_status = rs.getString(6);

                order_model ord = new order_model(order_id, order_date, fuel_type, order_quantity, delivery_date, order_status);
                orders.add(ord);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return orders;
        }
	
}


