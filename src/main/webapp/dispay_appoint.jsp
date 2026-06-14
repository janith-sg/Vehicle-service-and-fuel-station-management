<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard</title>
  
  <link href="https://fonts.googleapis.com/css?family=Playfair+Display:700,900&display=swap" rel="stylesheet">
   <link rel="stylesheet" href="readapp.css">
    
    
   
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
      
      <div class="top-bar">
      <button id="create-btn" class ="create-btn" type="button"
      onclick="window.location.href='insert_appoint.jsp';">+Create</button>
      </div> 
      <div class="content">
      <h2> Appointment Table</h2>
<table border="1">
    <tr>
       <th>Appointment ID</th>
       <th>Vehicle Number</th>
       <th>Vehicle Type</th>
       <th>Service Type</th>
       <th>Staff ID</th>
       <th>Appointment Date</th>
       <th>Appointment Time</th>
       <th>Description</th>
       <th>Action</th>
   </tr>
     <c:forEach var ="appointment" items="${appointments}">
     <tr>
     <td> ${appointment.appointment_id}</td>
     <td> ${appointment.vehicle_number}</td>
     <td>${appointment.vehicle_type}</td>
     <td> ${appointment.service_type}</td>
     <td>${appointment.staff_id}</td>
     <td>${appointment.appointment_date}</td>
     <td>${appointment.appointment_time}</td>
     <td>${appointment.description}</td>
     <td>
        <a href="updateapp.jsp?appointment_id=${appointment.appointment_id}&vehicle_number= ${appointment.vehicle_number}&vehicle_type=${appointment.vehicle_type}&service_type=${appointment.service_type}&staff_id=${appointment.staff_id}&appointment_date=${appointment.appointment_date}&appointment_time=${appointment.appointment_time}&description=${appointment.description}">
   
        <button>Update</button>
        </a>
        <form action="deleteappServlet" method="post">
                 <input type="hidden" name="appointment_id" value="${appointment.appointment_id}" />
        <button>Delete</button>
        
        </form>
      </td>

  </tr>
  </c:forEach>
</table>
      
      
      
      
      
    
    
    
    
    
    
    
    
    
    
    
 </div>
    </div>
  </div>
</body>
</html>
