package FuelStaff;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class FuelStaffCtrl {
    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // Insert fuel staff
    public static boolean insertdata(String userName, String password) {
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "INSERT INTO fuelstaffdata VALUES(0,'" + userName + "','" + password + "')";
            return stmt.executeUpdate(sql) > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Login validation
    public static List<FuelStaffModel> loginValidate(String userName, String password) {
        ArrayList<FuelStaffModel> staff = new ArrayList<>();
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT * FROM fuelstaffdata WHERE username='" + userName + "' AND password='" + password + "'");
            
            if (rs.next()) {
                staff.add(new FuelStaffModel(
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

    // Update fuel staff profile
    public static boolean updateprofile(String id, String userName, String password) {
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "UPDATE fuelstaffdata SET username='" + userName + "', password='" + password + "' "
                       + "WHERE id='" + id + "'";
            return stmt.executeUpdate(sql) > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
