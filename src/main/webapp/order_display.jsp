<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Table</title>
    <script src="order_create.js"></script>
    <link rel="stylesheet" href="order_display.css">
</head>
<body>

<div class="dashboard-container">
    <div class="sidebar">
        <div class="profile-section">
            <a href="profile.jsp" class="profile-photo-link">
                <img src="img/iconp.png" alt="Profile" class="profile-photo" style="width:120px; height: 120px;">
            </a>
        </div>

        <div class="sidebar-buttons">
            <button type="button" class="nav-button" onclick="window.location.href='fuelgetallservlet'">
                Manage Vehicle Service Info
            </button>
            <button type="button" class="nav-button" onclick="window.location.href='fuelinfo.jsp'">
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
            
        <a href="homepage.jsp">Home</a>
        <a href="PublicServiceList">Fuel</a>
        <a href="PublicFuelListServlet">Vehicle Service</a>
        <a href="AboutUs.html">FAQ</a>
        <a href="ContactUs.html">About Us</a>
        <a href="FAQ.jsp">Contact Us</a>
      
        </div>
        <div class="content">
            <h2>Order Table</h2>
            <table>
                <thead>
                    <tr>
                        <th>Order Id</th>
                        <th>Order Date</th>
                        <th>Fuel Type</th>
                        <th>Order Quantity</th>
                        <th>Delivery Date</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="orders" items="${allorders}">
                        <tr>
                            <td>${orders.order_id}</td>
                            <td>${orders.oder_date}</td>
                            <td>${orders.fuel_type}</td>
                            <td>${orders.oder_quentity}</td>
                            <td>${orders.delevery_date}</td>
                            <td>${orders.oder_status}</td>
                            <td>
                                <a href="order_update.jsp?order_id=${orders.order_id}&oder_date=${orders.oder_date}&fuel_type=${orders.fuel_type}&oder_quentity=${orders.oder_quentity}&delevery_date=${orders.delevery_date}&oder_status=${orders.oder_status}">
                                    <button type="button">Update</button><br>
                                </a>

                                <form action="delete_order_servlet" method="post">
                                    <input type="hidden" name="order_id" value="${orders.order_id}">
                                    <button type="submit">Delete</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <button type="button" class="add-order-btn" onclick="window.location.href='oder_create.jsp'">Add New Order</button>
        </div>
    </div>
</div>

</body>
</html>