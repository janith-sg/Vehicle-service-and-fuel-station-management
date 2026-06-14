package CustomerServiceReq;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class CustomerServiceReqController {

    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // Insert data into servicereq table
    public static boolean insertdata(String vehiclenumber, String vehicletype, String servicetype, String additionalnotes, String mobilenumber) {
        boolean isSuccess = false;
        try {
            con = ServiceReqDBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "INSERT INTO servicereq VALUES (0, '" + vehiclenumber + "', '" + vehicletype + "', '" + servicetype + "', '" + additionalnotes + "', '" + mobilenumber + "')";
            int rs = stmt.executeUpdate(sql);
            isSuccess = rs > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    // Get record by ID from servicereq table
    public static List<CustomerServiceReqModel> getById(String Id) {
        int convertedID = Integer.parseInt(Id);
        ArrayList<CustomerServiceReqModel> customer = new ArrayList<>();
        try {
            con = ServiceReqDBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * FROM servicereq WHERE id = '" + convertedID + "'";
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                int id = rs.getInt(1);
                String vehiclenumber = rs.getString(2);
                String vehicletype = rs.getString(3);
                String servicetype = rs.getString(4);
                String additionalnotes = rs.getString(5);
                String mobilenumber = rs.getString(6);

                CustomerServiceReqModel rm = new CustomerServiceReqModel(id, vehiclenumber, vehicletype, servicetype, additionalnotes, mobilenumber);
                customer.add(rm);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return customer;
    }

    // Get all records from servicereq table
    public static List<CustomerServiceReqModel> getAllcustomer() {
        ArrayList<CustomerServiceReqModel> customers = new ArrayList<>();
        try {
            con = ServiceReqDBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * FROM servicereq";
            rs = stmt.executeQuery(sql);
            while (rs.next()) {
                int id = rs.getInt(1);
                String vehiclenumber = rs.getString(2);
                String vehicletype = rs.getString(3);
                String servicetype = rs.getString(4);
                String additionalnotes = rs.getString(5);
                String mobilenumber = rs.getString(6);

                CustomerServiceReqModel rm = new CustomerServiceReqModel(id, vehiclenumber, vehicletype, servicetype, additionalnotes, mobilenumber);
                customers.add(rm);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return customers;
    }
    
    //UPDATE data
    public static boolean updatedata(String id,String vehiclenumber, String vehicletype,String servicetype,String additionalnotes,String mobilenumber) {
    	
    	boolean isSuccess = false;
    	
    	try {
    		//DB Connection
            con = ServiceReqDBConnection.getConnection();
            stmt = con.createStatement();
            
            //sql query
            String sql = "UPDATE servicereq SET vehiclenumber='" + vehiclenumber + 
                    "', vehicletype='" + vehicletype + 
                    "', servicetype='" + servicetype + 
                    "', additionalnotes='" + additionalnotes + 
                    "', mobilenumber='" + mobilenumber + 
                    "' WHERE id='" + id + "'";
            int rs = stmt.executeUpdate(sql);
            
            if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}

    	}
    	catch (Exception e){
            e.printStackTrace();
        }
    	return isSuccess;
    }
    
    //Delete Data
    public static boolean deletedata(String id) {
    	boolean isSuccess = false;
    	int convID = Integer.parseInt(id);
    	try {
    		//DBConnection
    		con = ServiceReqDBConnection.getConnection();
            stmt = con.createStatement();
            String	sql = "delete from servicereq where id='"+convID+"'";
            int rs = stmt.executeUpdate(sql);
            
            if(rs>0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
            
            
    	}
    	catch (Exception e){
            e.printStackTrace();
        }
    	return isSuccess;
    }
}
