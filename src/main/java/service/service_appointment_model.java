package service;

public class service_appointment_model {

    private int appointment_id;
    
    private String vehicle_number;
    private String vehicle_type;
    private String service_type;
    private String staff_id;
    private String appointment_date;
    private String appointment_time;
    private String description;

    
    //Constructor to initialize the service appointment model with details
    public service_appointment_model(int appointment_id, String vehicle_number,
                                     String vehicle_type, String service_type, String staff_id,
                                     String appointment_date, String appointment_time, String description) {
        this.appointment_id = appointment_id;
        
        this.vehicle_number = vehicle_number;
        this.vehicle_type = vehicle_type;
        this.service_type = service_type;
        this.staff_id = staff_id;
        this.appointment_date = appointment_date;
        this.appointment_time = appointment_time;
        this.description = description;
    }

    // Getters and setters
    public int getAppointment_id() {
        return appointment_id;
    }

    public void setAppointment_id(int appointment_id) {
        this.appointment_id = appointment_id;
    }

  

    public String getVehicle_number() {
        return vehicle_number;
    }

    public void setVehicle_number(String vehicle_number) {
        this.vehicle_number = vehicle_number;
    }

    public String getVehicle_type() {
        return vehicle_type;
    }

    public void setVehicle_type(String vehicle_type) {
        this.vehicle_type = vehicle_type;
    }

    public String getService_type() {
        return service_type;
    }

    public void setService_type(String service_type) {
        this.service_type = service_type;
    }

    public String getStaff_id() {
        return staff_id;
    }

    public void setStaff_id(String staff_id) {
        this.staff_id = staff_id;
    }

    public String getAppointment_date() {
        return appointment_date;
    }

    public void setAppointment_date(String appointment_date) {
        this.appointment_date = appointment_date;
    }

    public String getAppointment_time() {
        return appointment_time;
    }

    public void setAppointment_time(String appointment_time) {
        this.appointment_time = appointment_time;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}