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
      
      
     
    
    <form class="modern-form" action="insertFuelservlet" method="POST">
       <fieldset style="display: inline-block;"> 
       <legend>Create new Fuel Type</legend>
        <label for="fuel_name">Fuel Name:</label><br>
<select id="fuel_name" name="fuel_name" required>
<option value="" disabled selected>Select</option>
    <option value="Lanka Petrol 92 Octane">Lanka Petrol 92 Octane</option>
    <option value="Lanka Petrol 95 Octane Euro 4">Lanka Petrol 95 Octane Euro 4</option>
    <option value="Lanka Super Petrol">Lanka Super Petrol</option>
    <option value="Lanka Auto Diesel">Lanka Auto Diesel</option>
    <option value="XtraMile Diesel">XtraMile Diesel</option>
</select><br><br>

        
        
        <label for="fuel_description">Fuel Description:</label><br>
        <textarea id="fuel_description" name="fuel_description" required></textarea><br><br>

        
        <label for="fuel_price">Fuel Price:</label><br>
        <input type="text" id="fuel_price" name="fuel_price"  required><br><br>

        
        <label>Supplier:</label><br>
<input type="checkbox" id="ceypetco" name="supplier" value="Ceypetco">
<label for="ceypetco">Ceypetco</label><br>
<input type="checkbox" id="lankaioc" name="supplier" value="Lanka IOC">
<label for="lankaioc">Lanka IOC</label><br><br>


        
        <label>Status:</label><br>
    <input type="radio" id="status" name="status" value="available" checked>
    <label for="status-active">Available</label>
    <input type="radio" id="status2" name="status" value="not available">
    <label for="status-inactive">Not Available</label>
    <br><br>

        
        <input type="submit" name="submit" value="addnewfuel">
        </fieldset>
    </form>
 </div>
    </div>
  </div>
</body>
</html>
