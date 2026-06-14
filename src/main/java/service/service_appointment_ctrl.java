package service;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 * Controller class for managing service appointment operations (CRUD).
 */
public class service_appointment_ctrl {
    
    // Database connection and query components.
    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;


    public static boolean insertdata(String vehicle_number, String vehicle_type, String service_type, 
                                     String staff_id, String appointment_date, 
                                     String appointment_time, String description) {
        boolean isSuccess = false;

        try {
            // Establishing database connection.
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            // Inserting data into the service_appointment table.
            String sql = "INSERT INTO service_appointment VALUES (0, '" + vehicle_number + "', '" 
                       + vehicle_type + "', '" + service_type + "', '" + staff_id + "', '" 
                       + appointment_date + "', '" + appointment_time + "', '" + description + "')";
            
            int rs = stmt.executeUpdate(sql);
            isSuccess = rs > 0; // If insertion is successful, rs > 0.
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

   
    public static List<service_appointment_model> getById(String appointment_Id) {
        int convertedID = Integer.parseInt(appointment_Id);
        ArrayList<service_appointment_model> appointment = new ArrayList<>();

        try {
            // Establishing connection and executing query.
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * FROM service_appointment WHERE appointment_id = '" + convertedID + "'";
            rs = stmt.executeQuery(sql);

            // Adding the retrieved appointment details to the list.
            while (rs.next()) {
                service_appointment_model app = new service_appointment_model(
                        rs.getInt(1), rs.getString(2), rs.getString(3), 
                        rs.getString(4), rs.getString(5), rs.getString(6), 
                        rs.getString(7), rs.getString(8));
                appointment.add(app);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return appointment;
    }

    /**
     * Retrieves all service appointments.
     * 
     * @return A list of all appointments.
     */
    public static List<service_appointment_model> getAllappointment() {
        ArrayList<service_appointment_model> appointments = new ArrayList<>();

        try {
            // Connecting to the database and retrieving all appointments.
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "SELECT * FROM service_appointment";
            rs = stmt.executeQuery(sql);

            // Adding each appointment to the list.
            while (rs.next()) {
                service_appointment_model app = new service_appointment_model(
                        rs.getInt(1), rs.getString(2), rs.getString(3), 
                        rs.getString(4), rs.getString(5), rs.getString(6), 
                        rs.getString(7), rs.getString(8));
                appointments.add(app);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return appointments;
    }

   
    public static boolean updatedata(int appointment_id, String vehicle_number, 
                                     String vehicle_type, String service_type, 
                                     String staff_id, String appointment_date, 
                                     String appointment_time, String description) {
        try {
            // Establishing database connection.
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            // Updating appointment details.
            String sql = "UPDATE service_appointment SET vehicle_number='" + vehicle_number + 
                         "', vehicle_type='" + vehicle_type + 
                         "', service_type='" + service_type + 
                         "', staff_id='" + staff_id + 
                         "', appointment_date='" + appointment_date + 
                         "', appointment_time='" + appointment_time + 
                         "', description='" + description + 
                         "' WHERE appointment_id='" + appointment_id + "'";
            
            int rs = stmt.executeUpdate(sql);
            isSuccess = rs > 0; // If update is successful, rs > 0.
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    /**
     * Deletes a service appointment by ID.
     * 
     * @param appointment_id The ID of the appointment to delete.
     * @return true if the deletion is successful, false otherwise.
     */
    public static boolean deletedata(String appointment_id) {
        int convID = Integer.parseInt(appointment_id);

        try {
            // Establishing database connection and deleting appointment.
            con = DBConnection.getConnection();
            stmt = con.createStatement();
            String sql = "DELETE FROM service_appointment WHERE appointment_id='" + convID + "'";
            int rs = stmt.executeUpdate(sql);
            isSuccess = rs > 0; // If deletion is successful, rs > 0.
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    /**
     * Retrieves all service appointments (same as getAllappointment).
     * 
     * @return A list of all service appointments.
     */
    public static List<service_appointment_model> Viewappointment() {
        return getAllappointment(); // Reusing the same logic for retrieving all appointments.
    }
}
