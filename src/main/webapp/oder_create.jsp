<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Create</title>
<script src="order_create.js"></script>
<link rel="stylesheet" href="CSS/oder_create.css">
</head>
<body>

<div class="dashboard-container">
    <div class="sidebar">
  <div class="profile-section">
    <a href="profile.jsp" class="profile-photo-link">
      <img src="img/iconp.png" alt="Profile" class="profile-photo">
      
    </a>
    </div>
   
  <div class="sidebar-buttons">
            <button type="button" class="nav-button" onclick="window.location.href='sorry.jsp'">
                Manage Vehicle Service Info
            </button>
            <button type="button" class="nav-button" onclick="window.location.href='sorry.jsp'">
                Manage Fuel Info
            </button>
            <button type="button" class="nav-button" onclick="window.location.href='sorry.jsp'">
                Manage Service Appointments
            </button>
            <button type="button" class="nav-button" onclick="window.location.href='getAll_servlet'">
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
      
      
     
    
    <h2>Insert Fuel Order</h2>
   <form action="insert_oder_servlet" method="post" class="modern-form">
    <label for="order_date">Order Date:</label><br>
    <input type="date" id="order_date" name="order_date" required>

    <label for="fuel_type">Fuel Type:</label><br>
    <select id="fuel_type" name="fuel_type" required>
        <option value="Lanka Petrol 92">Lanka Petrol 92</option>
        <option value="Lanka Petrol 95 Euro 4">Lanka Petrol 95 Euro 4</option>
        <option value="Lanka Super Petrol">Lanka Super Petrol</option>
        <option value="Lanka Auto Diesel">Lanka Auto Diesel</option>
        <option value="XtraMile Diesel">XtraMile Diesel</option>
    </select>

    <label for="order_quentity">Order Quantity (Liters):</label><br>
    <input type="number" id="order_quentity" name="order_quentity" min="1" required>

    <label for="delevery_date">Delivery Date:</label><br>
    <input type="date" id="delevery_date" name="delevery_date" required>

    <label for="order_status">Order Status:</label><br>
    <select id="order_status" name="order_status" required>
        <option value="Pending">Pending</option>
        <option value="Processing">Processing</option>
        <option value="Completed">Completed</option>
    </select>

    <input type="submit" value="Submit Order">
</form>

 </div>
    </div>
  </div>




    
</body>
</html>