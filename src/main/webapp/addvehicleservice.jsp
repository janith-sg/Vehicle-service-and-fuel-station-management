<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard</title>
  
  <link href="https://fonts.googleapis.com/css?family=Playfair+Display:700,900&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="Dashboardstyles.css">
  <link rel="stylesheet" href="createfuelbtn.css">
  <link rel="stylesheet" href="servicetable.css">
</head>
<body>
  <div class="dashboard-container">
    <div class="sidebar">
      <div class="profile-section">
        <a href="AdminProfileServlet" class="profile-photo-link">
          <img src="icon.png" alt="Profile" class="profile-photo">
        </a>
      </div>
      <div class="sidebar-buttons">
        <button type="button" class="nav-button" onclick="window.location.href='serviceGetallservlet'">
          Manage Vehicle Service Info
        </button>
        <button type="button" class="nav-button" onclick="window.location.href='fuelGetallservlet'">
          Manage Fuel Info
        </button>
        <button type="button" class="nav-button" onclick="window.location.href='sorry.jsp'">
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
        <!-- Form to submit a new service -->
        <form class="modern-form" action="addServiceservlet" id="addvehicle" method="POST">
          <fieldset style="display: inline-block;">
            <legend>Submit New Vehicle Service</legend>
            
            <label for="service_name">Service Name:</label><br>
            <select id="service_name" name="service_name" required>
              <option value="" disabled selected>Select</option>
              <option value="Oil Change">Oil Change</option>
              <option value="Vehicle Wash">Vehicle Wash</option>
              <option value="Tire Replacement">Tire Replacement</option>
              <option value="Brake Inspection">Brake inspection</option>
              <option value="Engine Diagnostics">Engine Diagnostics</option>
            </select><br><br>
            
            <label for="service_description">Service Description:</label><br>
            <textarea id="service_description" name="service_description" required></textarea><br><br>
            
            <label for="service_price">Service Price:</label><br>
            <input type="number" id="service_price" name="service_price" required min="0" step="1"><br><br>
            
            <label>Status:</label><br>
            <input type="radio" id="service_duration" name="service_duration" value="active" checked>
            <label for="status-active">Active</label>
            <input type="radio" id="service_duration2" name="service_duration" value="inactive">
            <label for="status-inactive">Inactive</label>
            <br><br>
            
            <label>Available from:</label><br> 
            <input type="date" id="available_since" name="available_since" required><br><br>
            
            <input type="submit" name="submit" value="addnewservice">
          </fieldset>
        </form>
      </div>
    </div>
  </div>
  <!-- JavaScript to prevent past dates for 'available_since' -->
  <script>
    document.getElementById('addvehicle').addEventListener('submit', function(event) {
      const dateInput = document.getElementById('available_since').value;
      if (dateInput) {
        const selectedDate = new Date(dateInput);
        const today = new Date();
        today.setHours(0, 0, 0, 0); // Set to midnight for accurate comparison
        if (selectedDate < today) {
          alert('Available from date cannot be in the past.');
          event.preventDefault(); // Prevent form submission
        }
      }
    });
  </script>
</body>
</html>
