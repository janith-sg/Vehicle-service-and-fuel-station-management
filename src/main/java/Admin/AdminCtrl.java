package Admin;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class AdminCtrl {
    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // Insert admin (for admin creation)
    public static boolean insertdata(String userName, String password) {
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "INSERT INTO admindata VALUES(0,'" + userName + "','" + password + "')";
            int rs = stmt.executeUpdate(sql);
            return rs > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Login validation
    public static List<AdminModel> loginValidate(String userName, String password) {
        ArrayList<AdminModel> admin = new ArrayList<>();
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * FROM admindata WHERE username='" + userName + "' AND password='" + password + "'";
            rs = stmt.executeQuery(sql);
            
            if (rs.next()) {
                admin.add(new AdminModel(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return admin;
    }

    // Get admin profile
    public static List<AdminModel> adminProfile(String Id) {
        int convertID = Integer.parseInt(Id);
        ArrayList<AdminModel> admin = new ArrayList<>();
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            rs = stmt.executeQuery("SELECT * FROM admindata WHERE id='" + convertID + "'");
            
            if (rs.next()) {
                admin.add(new AdminModel(
                    rs.getInt("id"),
                    rs.getString("username"),
                    rs.getString("password")
                ));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return admin;
    }

    // Update admin profile
    public static boolean updateprofile(String id, String userName, String password) {
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "UPDATE admindata SET username='" + userName + "', password='" + password + "' "
                       + "WHERE id='" + id + "'";
            return stmt.executeUpdate(sql) > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
