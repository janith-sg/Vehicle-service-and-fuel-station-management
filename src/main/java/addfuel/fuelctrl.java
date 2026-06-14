package addfuel;

import java.sql.Connection;


import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;



public class fuelctrl {
	
	//connect DB
		private static boolean isSuccess;
		private static Connection con=null;
		private static Statement stmt =null;
		private static ResultSet rs=null;
		
		//insert data function
		public static boolean insertdata(String fuel_name, String fuel_description, String fuel_price,
				String supplier, String status) {
			boolean isSuccess =false;
			try {
				con=DBConnectionv.getConnection();
				stmt=con.createStatement();
				
				 String sql="insert into vehicle_fuel values(0,'"+fuel_name+"','"+fuel_description+"','"+fuel_price+"','"+supplier+"','"+status+"')";
	             int rs =stmt.executeUpdate(sql);
	 			
	 			if(rs>0)
	 			{
	 				isSuccess= true;
	 			}else
	 			{
	 				isSuccess=false;
	 			}
	 		}
	 		catch (Exception e) {
	 		    e.printStackTrace();
	 		   
	 		}
	 		
	 		return isSuccess;
			}
		
		//getbyid
		public static List<fuelmodel> getById(String fuel_Id){
			
			int convertedID= Integer.parseInt(fuel_Id);
			
			ArrayList <fuelmodel> fuel = new ArrayList<>();
			
			try {
				
				con=DBConnectionv.getConnection();
				stmt=con.createStatement();
				
				String sql ="select * from vehicle_fuel where fuel_id= '"+convertedID+"'";
				
				rs = stmt.executeQuery(sql);
				
				while (rs.next()) {
					int fuel_id = rs.getInt(1);
					String fuel_name=rs.getString(2);
				    String fuel_description=rs.getString(3);
					int fuel_price=rs.getInt(4);
				    String supplier=rs.getString(5);
					String status=rs.getString(6);
					
					fuelmodel sk = new fuelmodel(fuel_id,fuel_name,fuel_description,fuel_price,supplier,status);
					fuel.add(sk);
					
				}
				
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			
			return fuel;
		}
		
		
		//getAll Data
		public static List<fuelmodel> getallFuels (){
			ArrayList <fuelmodel> fuels = new ArrayList<>();	
			
	try {
				
				con=DBConnectionv.getConnection();
				stmt=con.createStatement();
				
				String sql ="select * from vehicle_fuel ";
				
				rs = stmt.executeQuery(sql);
				
				while (rs.next()) {
					int fuel_id = rs.getInt(1);
					String fuel_name=rs.getString(2);
				    String fuel_description=rs.getString(3);
					int fuel_price=rs.getInt(4);
				    String supplier=rs.getString(5);
					String status=rs.getString(6);
					
					fuelmodel fk = new fuelmodel(fuel_id,fuel_name,fuel_description,fuel_price,supplier,status);
					
					fuels.add(fk);
					
				}
				
			}
			catch(Exception e) {
				e.printStackTrace();
			}
			
			return fuels;
		}
		//update data
		public static boolean updatedata(String fuel_id,String fuel_name, String fuel_description, String fuel_price,
				String supplier, String status) {
			try {
				
				con=DBConnectionv.getConnection();
				stmt=con.createStatement();
				
				String sql="update vehicle_fuel set fuel_name='"+fuel_name+"',fuel_description='"+fuel_description+"',fuel_price='"+fuel_price+"',supplier='"+supplier+"',status='"+status+"'"+
				"where fuel_id='"+fuel_id+"'";
				
				 int rs =stmt.executeUpdate(sql);
		 			
		 			if(rs>0)
		 			{
		 				isSuccess= true;
		 			}else
		 			{
		 				isSuccess=false;
		 			}
				
			}
			catch(Exception e) {
					e.printStackTrace();
				
			}
			return isSuccess;
		}
		
		//delete data
		public static boolean deletedata(String fuel_id) {
			int convID = Integer.parseInt(fuel_id);
			try {
				
				//Connection
				con=DBConnectionv.getConnection();
				stmt=con.createStatement();
				String sql ="delete from vehicle_fuel where fuel_id='"+convID+"'";
				int rs=stmt.executeUpdate(sql);
				if(rs>0) {
					isSuccess = true;
				}
				else {
					isSuccess=false;
				}
			}
			catch(Exception e)
			{
				e.printStackTrace();
			}
			return isSuccess;
		}
		
		}
		
		
		
		
		
		
