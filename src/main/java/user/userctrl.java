package user;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import addfuel.DBConnectionv;
import addfuel.fuelmodel;
import addvservice.DBConnection;

public class userctrl {
	
	//connect DB
			private static boolean isSuccess;
			private static Connection con=null;
			private static Statement stmt =null;
			private static ResultSet rs=null;
			
			//insert data function
			public static boolean insertdata(String name, String gmail,String userName, String password,
					String phone) {
				boolean isSuccess =false;
				try {
					con=DBConnection2.getConnection();
					stmt=con.createStatement();
					
					 String sql="insert into userdata values(0,'"+name+"','"+gmail+"','"+userName+"','"+password+"','"+phone+"')";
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

			
			//login validate
			
			public static List<UserModel>loginValidate(String userName,String password){
				
				
				ArrayList<UserModel> user= new ArrayList<>();
				
				try {
					//db connection
					
					con=DBConnection.getConnection();
					stmt=con.createStatement();
					String sql = "SELECT * FROM userdata WHERE userName='" + userName + "' AND password='" + password + "'";

					
					 rs= stmt.executeQuery(sql);
					
					if (rs.next()) {
						int id=rs.getInt(1);
						String name=rs.getString(2);
						String gmail=rs.getString(3);
						String username =rs.getString(4);
						String pass=rs.getString(5);
						String phone=rs.getString(6);
						
						UserModel u = new UserModel(id,name,gmail,username,pass,phone);
						user.add(u);
					}
				}
				catch (Exception e) {
					e.printStackTrace();
				}
				return user;
			}
			
			//profile
			public static List<UserModel>userProfile(String Id){
				int convertID=Integer.parseInt(Id);
				ArrayList<UserModel> user =new ArrayList <>();
				try {
					//DB
					con=DBConnection.getConnection();
					stmt=con.createStatement();
					String sql="select *from userdata where id ='"+convertID+"'";
					rs=stmt.executeQuery(sql);
					if (rs.next()) {
						int id=rs.getInt(1);
						String name=rs.getString(2);
						String gmail=rs.getString(3);
						String userName =rs.getString(4);
						String password=rs.getString(5);
						String phone=rs.getString(6);
						
						UserModel u = new UserModel(id,name,gmail,userName,password,phone);
						user.add(u);
					}
				}catch (Exception e) {
					e.printStackTrace();
				}
				return user;
			}
			
			
			//getbyid
			public static List<UserModel> getById(String Id){
				
				int convertedID= Integer.parseInt(Id);
				
				ArrayList <UserModel> user = new ArrayList<>();
				
				try {
					
					con=DBConnection2.getConnection();
					stmt=con.createStatement();
					
					String sql ="select * from userdata where id= '"+convertedID+"'";
					
					rs = stmt.executeQuery(sql);
					
					while (rs.next()) {
						int id = rs.getInt(1);
						String name=rs.getString(2);
					    String gmail=rs.getString(3);
						String userName=rs.getString(4);
					    String password=rs.getString(5);
						String phone=rs.getString(6);
						
						UserModel uk = new UserModel(id,name,gmail,userName,password,phone);
						user.add(uk);
						
					}
					
				}
				catch(Exception e) {
					e.printStackTrace();
				}
				
				return user;
			}
			
			
			//user update
			
			public static boolean updateprofile(String id,String name, String gmail, String userName,
					String password, String phone) {
				try {
					
					con=DBConnection2.getConnection();
					stmt=con.createStatement();
					
					String sql="update userdata set name='"+name+"',gmail='"+gmail+"',userName='"+userName+"',password='"+password+"',phone='"+phone+"'"+
					"where id='"+id+"'";
					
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
}
