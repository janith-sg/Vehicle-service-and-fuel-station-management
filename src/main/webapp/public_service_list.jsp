<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <link rel="stylesheet" href="publicFuel.css">
    <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@700&display=swap" rel="stylesheet">
    <link rel="stylesheet" type="text/css" href="hf.css">
    <title>Available Vehicle Services</title>
</head>
<body>
<header>
        <div class="container">
            <div class="navbar">
                <div class="logo">
                    <span class="logo-icon">⛽</span>
                    Auto<span>Care</span>
                </div>
                <ul class="nav-links">
                    <li><a href="homepage.jsp">Home</a></li>
                    <li><a href="PublicServiceList">Services</a></li>
                    <li><a href="PublicFuelListServlet">Fuel Prices</a></li>
                    <li><a href="AboutUs.html">About</a></li>
                    <li><a href="ContactUs.html">Contact</a></li>
                    <li><a href="FAQ.jsp">FAQ</a></li>
                    <li><a href="Login.jsp" class="btn">Book Now</a></li>
                </ul>
            </div>
        </div>
    </header>
   <div class="bg-gradient"></div>
    <div class="bg-pattern"></div>
    
    <div class="main-content">
        <div class="header">
            <h1>Available Vehicle Services</h1>
            
        </div>
        <div class="card-container">
            <c:forEach var="service" items="${serviceList}">
                <div class="fuel-card">
                    <div class="fuel-header">
                        <span class="fuel-name">${service.service_name}</span>
                    </div>
                    <div class="fuel-details">
                        <div class="fuel-info">
                            <span class="info-label">Price</span>
                            <span class="info-value price-value">Rs. ${service.service_price}</span>
                        </div>
                        <div class="fuel-info">
                            <span class="info-label">Status</span>
                            <span class="status-value">${service.service_duration}</span>
                        </div>
                        <div class="fuel-info">
                            <span class="info-label">Available Since</span>
                            <span class="info-value">${service.available_since}</span>
                        </div>
                        <div class="fuel-description">
                            <p>${service.service_description}</p>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-column">
                    <div class="logo" style="color: white; margin-bottom: 20px;">
                        <span class="logo-icon">⛽</span>
                        Auto<span>Care</span>
                    </div>
                    <p>Your trusted partner for vehicle service and quality fuel. We're committed to keeping your vehicle in top condition.</p>
                    <div class="social-links">
                        <a href="#" class="social-icon">📘</a>
                        <a href="#" class="social-icon">📱</a>
                        <a href="#" class="social-icon">📸</a>
                        <a href="#" class="social-icon">📺</a>
                    </div>
                </div>
                <div class="footer-column">
                    <h3>Quick Links</h3>
                    <ul class="footer-links">
                        <li><a href="#home">Home</a></li>
                        <li><a href="#services">Services</a></li>
                        <li><a href="#fuel">Fuel Prices</a></li>
                        <li><a href="#testimonials">Testimonials</a></li>
                        <li><a href="#contact">Contact</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Services</h3>
                    <ul class="footer-links">
                        <li><a href="#">Oil Change</a></li>
                        <li><a href="#">Brake Service</a></li>
                        <li><a href="#">Tire Service</a></li>
                        <li><a href="#">Engine Repair</a></li>
                        <li><a href="#">AC Service</a></li>
                        <li><a href="#">Car Detailing</a></li>
                    </ul>
                </div>
                <div class="footer-column">
                    <h3>Our Location</h3>
                    
                    <iframe src="https://www.google.com/maps/embed?pb=!1m14!1m8!1m3!1d253517.11477427508!2d79.9751129!3d6.8660302!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x3ae253677083ef23%3A0x62d7407f3a8805fe!2sAuto%20Care!5e0!3m2!1sen!2ssg!4v1746875902770!5m2!1sen!2ssg" width="400" height="200" style="border:0;" allowfullscreen="" loading="lazy" referrerpolicy="no-referrer-when-downgrade">
                    </iframe>
                    
                </div>
            </div>
            <div class="copyright">
                <p>&copy; 2025 AutoCare Pro. All Rights Reserved.</p>
            </div>
        </div>
    </footer>
</body>
</html>
