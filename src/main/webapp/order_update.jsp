<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" href="CSS/order_update_css.css">

<title>Update Fuel Order</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 20px;
    }
    .form-container {
        max-width: 600px;
        margin: 0 auto;
        padding: 20px;
        border: 1px solid #ddd;
        border-radius: 5px;
    }
    label {
        font-weight: bold;
    }
    input, select {
        width: 100%;
        padding: 8px;
        margin: 5px 0 15px 0;
        box-sizing: border-box;
        border: 1px solid #ccc;
        border-radius: 4px;
    }
    input[type="submit"] {
        background-color: #08528d;
        color: white;
        padding: 10px 15px;
        border: none;
        cursor: pointer;
    }
    input[type="submit"]:hover {
        background-color: #45a049;
    }
</style>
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
<%
// Get parameters from request
String order_id = request.getParameter("order_id");
String oder_date = request.getParameter("oder_date");
String fuel_type = request.getParameter("fuel_type");
String oder_quentity = request.getParameter("oder_quentity");
String delevery_date = request.getParameter("delevery_date");
String oder_status = request.getParameter("oder_status");

// Debug output
System.out.println("JSP Debug - Received parameters:");
System.out.println("order_id: " + order_id);
System.out.println("oder_date: " + oder_date);
System.out.println("fuel_type: " + fuel_type);
System.out.println("oder_quentity: " + oder_quentity);
System.out.println("delevery_date: " + delevery_date);
System.out.println("oder_status: " + oder_status);
%>

<div class="form-container">
    <h2>Update Fuel Order</h2>
    
    <form action="update_order_servlet" method="post">
        <label for="order_id">Order ID:</label>
        <input type="number" id="order_id" name="order_id" value="<%=order_id%>" readonly>
        
        <label for="order_date">Order Date (YYYY-MM-DD):</label>
        <input type="date" id="order_date" name="order_date" value="<%=oder_date%>" required>
        
        <label for="fuel_type">Fuel Type:</label>
        <select id="fuel_type" name="fuel_type" required>
            <option value="Lanka Petrol 92" <%= "Lanka Petrol 92".equals(fuel_type) ? "selected" : "" %>>Lanka Petrol 92</option>
            <option value="Lanka Petrol 95 Euro 4" <%= "Lanka Petrol 95 Euro 4".equals(fuel_type) ? "selected" : "" %>>Lanka Petrol 95 Euro 4</option>
            <option value="Lanka Super Petrol" <%= "Lanka Super Petrol".equals(fuel_type) ? "selected" : "" %>>Lanka Super Petrol</option>
                        <option value="Lanka Auto Diesel" <%= "Lanka Auto Diesel".equals(fuel_type) ? "selected" : "" %>>Lanka Auto Diesel</option>
                        <option value="XtraMile Diesel" <%= "XtraMile Diesel".equals(fuel_type) ? "selected" : "" %>>XtraMile Diesel</option>
            
        </select>
        
        <label for="order_quantity">Order Quantity (Liters):</label>
        <input type="number" id="oder_quentity" name="oder_quentity" value="<%=oder_quentity%>" min="1" required>
        
        <label for="delivery_date">Delivery Date (YYYY-MM-DD):</label>
        <input type="date" id="delivery_date" name="delevery_date" value="<%=delevery_date%>" required>
        
        <label for="order_status">Order Status:</label>
        <select id="order_status" name="order_status" required>
            <option value="Pending" <%= "Pending".equals(oder_status) ? "selected" : "" %>>Pending</option>
            <option value="Processing" <%= "Processing".equals(oder_status) ? "selected" : "" %>>Processing</option>
            <option value="Completed" <%= "Completed".equals(oder_status) ? "selected" : "" %>>Completed</option>
        </select>
        
        <input type="submit" value="Update Order">
    </form>
</div>
</div>
</body>
</html>





