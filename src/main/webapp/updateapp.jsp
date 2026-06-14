<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="insertapp.css">


<script defer>
    document.addEventListener('DOMContentLoaded', function() {
        const form = document.getElementById('appointmentForm');
        form.addEventListener('submit', function(event) {
            const vehicleNumber = form.vehicle_number.value.trim();
            if (vehicleNumber.length < 3) {
                alert('Vehicle Number must be at least 3 characters.');
                event.preventDefault();
                return;
            }

            const date = new Date(form.appointment_date.value);
            const today = new Date();
            if (date < today.setHours(0, 0, 0, 0)) {
                alert('Appointment date cannot be in the past.');
                event.preventDefault();
            }
        });
    });
  </script>
</head>
<body>
<div class="dashboard-container">
    <div class="sidebar">
  <div class="profile-section">
    <a href="profile.jsp" class="profile-photo-link">
      <img src="images/icon.png" alt="Profile" class="profile-photo">
      
    </a>
    </div>
   
 <div class="sidebar-buttons">
 <button type="button" class="nav-button" onclick="window.location.href='sorry.jsp'">
                Manage Vehicle Service Info
            </button>
            <button type="button" class="nav-button" onclick="window.location.href='sorry.jsp'">
                Manage Fuel Info
            </button>
            <button type="button" class="nav-button" onclick="window.location.href='getAllappointment'">
                Manage Service Appointments
            </button>
            <button type="button" class="nav-button" onclick="window.location.href='sorry.jsp'">
                Manage Fuel Orders
            </button>
</div>


  <button class="logout-btn">Logout</button>
</div>


    <div class="main-section">
      <div class="header">
        Admin Dashboard
      </div>
      <div class="topnav">
        <a href="homepage.jsp">Home</a>
        <a href="PublicServiceList">Fuel</a>
        <a href="PublicFuelListServlet">Vehicle Service</a>
        <a href="AboutUs.html">FAQ</a>
        <a href="ContactUs.html">About Us</a>
        <a href="FAQ.jsp">Contact Us</a>
      </div>
      <div class="content">

<%
    // Check if the appointment_id is available
    String appointment_id = request.getParameter("appointment_id");
    if (appointment_id == null || appointment_id.trim().isEmpty()) {
        out.println("<script>alert('Appointment ID is missing!'); window.history.back();</script>");
        return;
    }

    // Fetch other parameters (they should be passed from the previous page or controller)
    String vehicle_number = request.getParameter("vehicle_number");
    String vehicle_type = request.getParameter("vehicle_type");
    String service_type = request.getParameter("service_type");
    String staff_id = request.getParameter("staff_id");
    String appointment_date = request.getParameter("appointment_date");
    String appointment_time = request.getParameter("appointment_time");
    String description = request.getParameter("description");
  %>
  
  <form action="updateappServlet" method="POST" class="modern-form">
    <fieldset> 
       <legend>Update Appointment Form</legend>
        <label for="AppointmentID">Appointment ID:</label><br>
        <input type="text" name="appointment_id" value="<%=appointment_id%>" readonly><br>
        
        <label for="vehicleNumber">Vehicle Number:</label><br>
        <input type="text" name="vehicle_number" value="<%=vehicle_number != null ? vehicle_number : ""%>" required><br>
        
        <label for="vehicleType">Vehicle Type:</label><br>
        <select id="vehicle_type" name="vehicle_type"  required>
        <option value="Car" <%="Car".equals(vehicle_type)?"selected":"" %>>Car </option>
        <option value="Van" <%="Van".equals(vehicle_type)?"selected":"" %>>Van </option>
        <option value="Motor Cycle" <%="Motor Cycle".equals(vehicle_type)?"selected":"" %>>Motor Cycle</option>
        <option value="Bus" <%="Bus".equals(vehicle_type)?"selected":"" %>>Bus</option>
        <option value="Other" <%="Other".equals(vehicle_type)?"selected":"" %>>Other</option>
        </select>
        <br>

        <label for="serviceType">Service Type:</label><br>
        <select id="service_type" name="service_type"  required>
        <option value="Oil Change" <%="Oil Change".equals(service_type)?"selected":"" %>>Oil Change </option>
        <option value="Vehicle Wash" <%="Vehicle Wash".equals(service_type)?"selected":"" %>>Vehicle Wash </option>
        <option value="Tire Replacement" <%="Tire Replacement".equals(service_type)?"selected":"" %>>Tire Replacement </option>
        <option value="Brake Inspection" <%="Brake Inspection".equals(service_type)?"selected":"" %>>Brake Inspection </option>
        <option value="Engine Diagnostic" <%="Engine Diagnostic".equals(service_type)?"selected":"" %>>Engine Diagnostic</option>
        </select>
        <br>

        <label for="staffID">Staff ID:</label><br>
        <input type="text" name="staff_id" value="<%=staff_id != null ? staff_id : ""%>" required><br>

        <label for="appointmentDate">Appointment Date:</label><br>
        <input type="date" name="appointment_date" value="<%=appointment_date != null ? appointment_date : ""%>" required><br>

        <label for="appointmentTime">Appointment Time:</label><br>
        <input type="time" name="appointment_time" value="<%=appointment_time != null ? appointment_time : ""%>" required><br>

        <label for="description">Description:</label><br>
        <textarea id="description" name="description" rows="4" cols="50" required><%=description != null ? description : ""%></textarea><br>

        <input type="submit" value="Submit">
        </fieldset>
    </form>
    </div>
    </div>
</body>

</html>