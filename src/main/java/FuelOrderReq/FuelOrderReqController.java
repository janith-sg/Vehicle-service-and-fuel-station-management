package FuelOrderReq;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import FuelOrderReq.FuelOrderReqDBConnection;
import FuelOrderReq.FuelOrderReqDBConnection;
import FuelOrderReq.FuelOrderReqModel;



public class FuelOrderReqController {
	
	//connect DB
	private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;
    
    //insert data function
    public static boolean insertdata(String vehiclenumber, String fueltype, String quantity, String mobilenumber, String paymentmethod) {
    	
    	boolean isSuccess = false;
        try {
            con = FuelOrderReqDBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "INSERT INTO fuelreq VALUES (0, '" + vehiclenumber + "', '" + fueltype + "', '" + quantity + "', '" + mobilenumber + "', '" + paymentmethod + "')";
            int rs =stmt.executeUpdate(sql);
            if(rs >0) {
            	isSuccess = true;
            }
            else {
            	isSuccess = false;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;

    }
    //Get by id function  
    public static List<FuelOrderReqModel> getById(String Id){
        int convertedID = Integer.parseInt(Id);
        ArrayList<FuelOrderReqModel> fuel = new ArrayList<>();
        
        try {
        con = FuelOrderReqDBConnection.getConnection();
        stmt = con.createStatement();
        String sql = "SELECT * FROM fuelreq WHERE id = '" + convertedID + "'";
        rs = stmt.executeQuery(sql);
        
        while (rs.next()) {
            int id = rs.getInt(1);
            String vehiclenumber = rs.getString(2);
            String fueltype = rs.getString(3);
            String quantity = rs.getString(4);
            String mobilenumber = rs.getString(5);
            String paymentmethod = rs.getString(6);

            FuelOrderReqModel rm = new FuelOrderReqModel(id, vehiclenumber, fueltype, quantity, mobilenumber, paymentmethod);
            fuel.add(rm);
        }
    } catch (Exception e) {
        e.printStackTrace();
    }
    return fuel;
    }

	//Get All data
/*	public static List<FuelOrderReqModel>getAllfuel(){
		
        ArrayList<FuelOrderReqModel> fuels = new ArrayList<>();
        try {
            con = FuelOrderReqDBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * FROM fuelreq";
            rs = stmt.executeQuery(sql);
            
            while (rs.next()) {
                int id = rs.getInt(1);
                String vehiclenumber = rs.getString(2);
                String fueltype = rs.getString(3);
                String quantity = rs.getString(4);
                String mobilenumber = rs.getString(5);
                String paymentmethod = rs.getString(6);

                FuelOrderReqModel rm = new FuelOrderReqModel(id, vehiclenumber, fueltype, quantity, mobilenumber, paymentmethod);
                fuels.add(rm);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return fuels;
	}*/
    
    public static List<FuelOrderReqModel> getAllfuel() {
        ArrayList<FuelOrderReqModel> fuels = new ArrayList<>();

        try {
            con = FuelOrderReqDBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * FROM fuelreq";  // Query to get all data
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int id = rs.getInt(1);
                String vehiclenumber = rs.getString(2);
                String fueltype = rs.getString(3);
                String quantity = rs.getString(4);
                String mobilenumber = rs.getString(5);
                String paymentmethod = rs.getString(6);

                FuelOrderReqModel fuel = new FuelOrderReqModel(id, vehiclenumber, fueltype, quantity, mobilenumber, paymentmethod);
                fuels.add(fuel);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        return fuels;
    }
	//UPDATE data
    public static boolean updatedata(String id,String vehiclenumber, String fueltype,String quantity,String mobilenumber,String paymentmethod) {
    	
    	boolean isSuccess = false;
    	
    	try {
    		//DB Connection
            con = FuelOrderReqDBConnection.getConnection();
            stmt = con.createStatement();
            
          //SQL query
            String sql = "UPDATE fuelreq SET vehiclenumber='" + vehiclenumber + 
                    "', fueltype='" + fueltype + 
                    "', quantity='" + quantity + 
                    "', mobilenumber='" + mobilenumber + 
                    "', paymentmethod='" + paymentmethod + 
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
    		con = FuelOrderReqDBConnection.getConnection();
            stmt = con.createStatement();
            String	sql = "delete from fuelreq where id='"+convID+"'";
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
