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
      color: #0074D9;           /* Blue color */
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
        <c:choose>
          <c:when test="${not empty sessionScope.role && not empty sessionScope[sessionScope.role]}">
            <h1 class="welcome-message">Welcome ${sessionScope.role} @
              <c:choose>
                <c:when test="${sessionScope.role == 'admin'}">
                  ${sessionScope.admin.userName}
                </c:when>
                <c:when test="${sessionScope.role == 'fuelstaff'}">
                  ${sessionScope.fuelstaff.userName}
                </c:when>
                <c:when test="${sessionScope.role == 'servicestaff'}">
                  ${sessionScope.servicestaff.userName}
                </c:when>
                <c:when test="${sessionScope.role == 'customer'}">
                  ${sessionScope.user.userName}
                </c:when>
              </c:choose>
            </h1>
          </c:when>
          <c:otherwise>
            <h2>Welcome Guest</h2>
          </c:otherwise>
        </c:choose>
      </div>
    </div>
  </div>
</body>
</html>

      
      