<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="Admin.AdminModel, FuelStaff.FuelStaffModel, 
    ServiceStaff.ServiceStaffModel, user.UserModel"%>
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
  <style>
    .content {
      display: flex;
      flex-direction: column;
      justify-content: center;  /* Vertical centering */
      align-items: center;      /* Horizontal centering */
      min-height: 400px;        /* Adjust as needed */
      position: relative;
    }
    .welcome-message {
      color: red;           /* Blue color */
      font-weight: bold;
      margin-top: 80px;         /* Pushes it further down */
      font-size: 2em;
      text-align: center;
      font-size: 2.1em;
    }
  </style>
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
        <button type="button" class="nav-button" onclick="window.location.href='serviceappointments.jsp'">
          Manage Service Appointments
        </button>
        <button type="button" class="nav-button" onclick="window.location.href='fuelorders.jsp'">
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
        <a href="fuelgetallservlet">Home</a>
        <a href="PublicFuelListServlet">Fuel</a>
        <a href="PublicServiceList">Vehicle Service</a>
        <a href="#">FAQ</a>
        <a href="#">About Us</a>
        <a href="#">Contact Us</a>
      </div>
      <div class="content">   
        
            <h1 class="welcome-message">Sorry you have no access to this functions!
              
            </h1>
         
      </div>
    </div>
  </div>
</body>
</html>

      
      