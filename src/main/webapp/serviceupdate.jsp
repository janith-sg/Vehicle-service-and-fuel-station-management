<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard</title>
  
  <link href="https://fonts.googleapis.com/css?family=Playfair+Display:700,900&display=swap" rel="stylesheet">
   <link rel="stylesheet" href="Dashboardstyles2.css">
   <link rel="stylesheet" href="updateform.css">
    
   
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
    
    <form action="updateServiceservlet" method="POST">
   <%
String service_id=request.getParameter("service_id");
String service_name=request.getParameter("service_name");
String service_description=request.getParameter("service_description");
String  service_price=request.getParameter("service_price");
String service_duration=request.getParameter("service_duration");
String available_since=request.getParameter("available_since");
%> 
    
        <fieldset  style="display: inline-block;">
        <legend>Update Vehicle Service</legend>
        
    
        <label for="service_id">Service ID:</label><br>
        <input type="text" id="service_id" name="service_id" value="<%=service_id %>" readonly><br><br>
        
      <label for="service_name">Service Name:</label><br>
<select id="service_name" name="service_name" required>
    <option value="Oil Change" <%= "Oil Change".equals(service_name) ? "selected" : "" %>>Oil Change</option>
    <option value="Vehicle Wash" <%= "Vehicle Wash".equals(service_name) ? "selected" : "" %>>Vehicle Wash</option>
    <option value="Tire Replacement" <%= "Tire Replacement".equals(service_name) ? "selected" : "" %>>Tire Replacement</option>
    <option value="Brake Inspection" <%= "Brake Inspection".equals(service_name) ? "selected" : "" %>>Brake inspection</option>
    <option value="Engine Diagnostics" <%= "Engine Diagnostics".equals(service_name) ? "selected" : "" %>>Engine Diagnostics</option>
    <!-- Add more options as needed -->
</select><br><br>

        
        
        <label for="service_description">Service Description:</label><br>
        <textarea id="service_description" name="service_description" required><%=service_description %></textarea><br><br>

        
        <label for="service_price">Service Price:</label><br>
<input type="number" id="service_price" name="service_price" value="<%=service_price %>" required min="0" step="1"><br><br>

        
           <label>Status:</label><br>
    <input type="radio" id="service_duration" name="service_duration" value="active" checked>
    <label for="status-active">Active</label>
    <input type="radio" id="service_duration2" name="service_duration" value="inactive">
    <label for="status-inactive">Inactive</label>
    <br><br>
    
        <label for="available_since">Available From (Date):</label><br>
        <input type="date" id="available_since" name="available_since" value="<%=available_since %>" required><br><br>

        
        <input type="submit" name="submit" value="update">
     </fieldset>
    </form>
 </div>
    </div>
  </div>
</body>
</html>
