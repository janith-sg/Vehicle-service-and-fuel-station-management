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
      
      <div class="top-bar">
    <button id="create-btn" class="create-btn" type="button"
    onclick="window.location.href='addfuel.jsp';">+ Create</button>
    
</div>

      
    <h2 class="centered-heading">Created Fuel types Information</h2>

<div class="table-container">
  <table class="modern-table">
    <tr>
      <th>Fuel ID</th>
      <th>Fuel Name</th>
      <th>Fuel Description</th>
      <th>fuel Price</th>
      <th>Supplier</th>
      <th>Status</th>
      <th>Action</th>
    </tr>
    <c:forEach var="fuels" items="${allfuels}">
      <tr>
        <td>${fuels.fuel_id}</td>
        <td>${fuels.fuel_name}</td>
        <td>${fuels.fuel_description}</td>
        <td>${fuels.fuel_price}</td>
        <td>${fuels.supplier}</td>
        <td>${fuels.status}</td>
        <td>
          <div class="table-actions">
            <a href="fuelupdate.jsp?fuel_id=${fuels.fuel_id }&fuel_name=${fuels.fuel_name}&fuel_description=${fuels.fuel_description}&fuel_price=${fuels.fuel_price}&supplier=${fuels.supplier}&status=${fuels.status}">
              <button type="button" class="update-btn">Update</button>
            </a>
            <form action="deleteFuelservlet" method="post" style="display:inline;">
              <input type="hidden" name="fuel_id" value="${fuels.fuel_id}" />
              <button type="submit" class="delete-btn">Delete</button>
            </form>
          </div>
        </td>
      </tr>
    </c:forEach>
  </table>
</div>

      </div>
    </div>
  </div>
</body>
</html>
