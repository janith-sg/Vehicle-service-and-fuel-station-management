package ServiceStaff;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class ServiceStaffCtrl {
    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // Insert service staff
    public static boolean insertdata(String userName, String password) {
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "INSERT INTO servicestaffdata VALUES(0,'" + userName + "','" + password + "')";
            return stmt.executeUpdate(sql) > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Login validation
    public static List<ServiceStaffModel> loginValidate(String userName, String password) {
        ArrayList<ServiceStaffModel> staff = new ArrayList<>();
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT * FROM servicestaffdata WHERE username='" + userName + "' AND password='" + password + "'");
            
            if (rs.next()) {
                staff.add(new ServiceStaffModel(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return staff;
    }

    // Get service staff profile
    public static List<ServiceStaffModel> staffProfile(String Id) {
        ArrayList<ServiceStaffModel> staff = new ArrayList<>();
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT * FROM servicestaffdata WHERE id='" + Integer.parseInt(Id) + "'");
            
            if (rs.next()) {
                staff.add(new ServiceStaffModel(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return staff;
    }
}
