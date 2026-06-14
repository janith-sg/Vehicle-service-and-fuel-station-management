<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard</title>
  <link href="https://fonts.googleapis.com/css?family=Playfair+Display:700,900&display=swap" rel="stylesheet">
  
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


  <button class="logout-btn" onclick="window.location.href='LogoutServlet'">Logout</button>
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
    

            <h2>Appointment Form</h2>

           
       <form action="insertappServlet" method="POST" id="appointmentForm" class="modern-form">
          <fieldset>
            <legend>Submit New Appointment</legend>

            <label for="vehicleNumber">Vehicle Number:</label>
            <input type="text" name="vehicle_number" required><br>

            <label for="vehicleType">Vehicle Type:</label>
            <select id="vehicle_type" name="vehicle_type" required>
              <option value="Car">Car</option>
              <option value="Van">Van</option>
              <option value="Motor Cycle">Motor Cycle</option>
              <option value="Bus">Bus</option>
              <option value="Other">Other</option>
            </select><br>

            <label for="serviceType">Service Type:</label>
            <select id="service_type" name="service_type" required>
              <option value="Oil Change">Oil Change</option>
              <option value="Vehicle Wash">Vehicle Wash</option>
              <option value="Tire Replacement">Tire Replacement</option>
              <option value="Brake Inspection">Brake Inspection</option>
              <option value="Engine Diagnostics">Engine Diagnostics</option>
            </select><br>

            <label for="staffID">Staff ID:</label>
            <input type="text" name="staff_id" required><br>

            <label for="appointmentDate">Appointment Date:</label>
            <input type="date" name="appointment_date" required><br>

            <label for="appointmentTime">Appointment Time:</label>
            <input type="time" name="appointment_time" required><br>

            <label for="description">Description:</label>
            <textarea name="description" rows="4" cols="50" required></textarea><br>

            <input type="submit" value="Submit">
          </fieldset>
        </form>
        </div>
    </div>
</body>
</html>
