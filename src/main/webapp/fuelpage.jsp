<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Available Fuel Types</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <div class="container">
        <h1>Available Fuel Types</h1>
        
        <div class="fuel-container">
            <c:forEach var="fuel" items="${fueltypes}">
                <div class="fuel-card">
                    <h2>${fuel.fuel_name}</h2>
                    <p>${fuel.fuel_description}</p>
                    <p class="price">Price: ${fuel.fuel_price}</p>
                    <p>Supplier: ${fuel.supplier}</p>
                    <p>Status: ${fuel.status}</p>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>
