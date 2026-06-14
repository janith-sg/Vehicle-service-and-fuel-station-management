<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
    
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Dashboard</title>
    <link rel="stylesheet" href="styles/customerdashboard.css">
</head>
<body>
    <div class="header">
        <div class="header-content">
            <h1>Customer Dashboard</h1>
            <div class="profile-circle">
                <a href="ProfileServlet">
                    <img src="styles/autohubicon.png" alt="Profile" class="profile-image">
                </a>
            </div>
        </div>
    </div>
    
    <div class="nav-menu">
        <a href="homepage.jsp">Home</a>
        <a href="PublicServiceList">Fuel</a>
        <a href="PublicFuelListServlet">Vehicle Service</a>
        <a href="AboutUs.html">FAQ</a>
        <a href="ContactUs.html">About Us</a>
        <a href="FAQ.jsp">Contact Us</a>
	<a href="ProfileServlet">Profile</a>
    </div>
    
    <div class="container">
        <div class="dashboard-options">
            <div class="option-card">
            <a href="CustomerServiceReqGetAllServlet">
               <button style='background-color:#a8d0f7; border:none'> <h3>Manage Vehicle Service Table</h3> </button>
            </a>
            </div>
            <div class="option-card">
            <a href="FuelOrderReqGetAllServlet">
               <button style='background-color:#a8d0f7; border:none'> <h3>Manage Fuel Order Table</h3> </button>
            </a>
            </div>
            <div class="option-card">
            <a href="viewAppointment">
               <button style='background-color:#a8d0f7; border:none'> <h3>Veiw Service Appointments</h3> </button>
            </a>
            
            </div>
            <div class="option-card">
            <a href="C_getAll_servlet">
               <button style='background-color:#a8d0f7; border:none'> <h3>Veiw Fuel Orders</h3> </button>
            </a>
            </div>
            
            <button class="logout-btn" onclick="window.location.href='LogoutServlet'">Logout</button>
        </div>
        
        <div class="dashboard-content">
            <div class="welcome-section">
                <c:choose>
        <c:when test="${not empty sessionScope.role && not empty sessionScope.user}">
            <h2>Welcome ${sessionScope.role} @${sessionScope.user.userName} !!!</h2>
        </c:when>
        <c:otherwise>
            <h2>Welcome Guest</h2>
        </c:otherwise>
    </c:choose>
        
                <p>Here's an overview of your account and recent activities.</p>
            </div>
            
            <div class="stats-grid">
                <div class="stat-card">
                    <p>Fuel Orders</p>
                    <h3>5</h3>
                </div>
                <div class="stat-card">
                    <p>Service Appointments</p>
                    <h3>2</h3>
                </div>
                <div class="stat-card">
                    <p>Vehicles</p>
                    <h3>3</h3>
                </div>
            </div>
            
            <div class="recent-activity">
                <h3>Recent Activity</h3>
                <div class="activity-item">
                    <p>Fuel order placed</p>
                    <span class="activity-date">May 9, 2025</span>
                </div>
                <div class="activity-item">
                    <p>Vehicle service scheduled</p>
                    <span class="activity-date">May 5, 2025</span>
                </div>
                <div class="activity-item">
                    <p>Oil change completed</p>
                    <span class="activity-date">April 28, 2025</span>
                </div>
            </div>
        </div>
    </div>
</body>
</html>