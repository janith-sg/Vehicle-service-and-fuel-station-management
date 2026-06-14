<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">						
    <title>Service Table</title>
    <link rel="stylesheet" type="text/css" href="styles/servicetable.css">
</head>
<body>
    <h2>Service Table</h2>
    <table border="1">
        <tr>
            <th>ID</th>
            <th>Vehicle Number</th>
            <th>Vehicle Type</th>
            <th>Service Type</th>
            <th>Additional Notes</th>
            <th>Mobile Number</th>
            <th>Action</th>
        </tr>
        
        <c:forEach var="customers" items="${allcustomers}">
            <tr>
                <td>${customers.id}</td>
                <td>${customers.vehiclenumber}</td>
                <td>${customers.vehicletype}</td>
                <td>${customers.servicetype}</td>
                <td>${customers.additionalnotes}</td>
                <td>${customers.mobilenumber}</td>
                <td>
                    <a href="Customerupdate.jsp?id=${customers.id}&vehiclenumber=${customers.vehiclenumber}&vehicletype=${customers.vehicletype}&servicetype=${customers.servicetype}&additionalnotes=${customers.additionalnotes}&mobilenumber=${customers.mobilenumber}">
                        <button>Update</button>
                    </a>
                    
                    <form action="CustomerServiceReqDeleteServlet" method="post">
                    <input type="hidden" name="id" value="${customers.id}"/>
                    <button style='background-color:red; color:white'>Delete</button>
                    </form>
                    
                </td>
            </tr>
        </c:forEach>
    </table>
    
    <br>

    <form action="CustomerServiceReqHome.jsp" method="get">
        <button type="submit">Add New Request</button>
    </form>
    
</body>
</html>