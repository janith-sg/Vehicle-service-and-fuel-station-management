<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Fuel Order Req Table</title>
<link rel="stylesheet" type="text/css" href="styles/fuelorderreq.css">

</head>
<body>
<h2>Fuel Order Req Table</h2>
<table border ="1">
	<tr>
		<th>id</th>
		<th>vehiclenumber</th>
		<th>fueltype</th>
		<th>quantity</th>
		<th>mobilenumber</th>
		<th>paymentmethod</th>
		<th>Action</th>
	</tr>
	
	<c:forEach var="fuel" items="${allfuels}">
	
	<tr>
		<td>${fuel.id}</td>
		<td>${fuel.vehiclenumber}</td>
		<td>${fuel.fueltype}</td>
		<td>${fuel.quantity}</td>
		<td>${fuel.mobilenumber}</td>
		<td>${fuel.paymentmethod}</td>
		
		<td>
			<a href="Fuelupdate1.jsp?id=${fuel.id}&vehiclenumber=${fuel.vehiclenumber}&fueltype=${fuel.fueltype}&quantity=${fuel.quantity}&mobilenumber=${fuel.mobilenumber}&paymentmethod=${fuel.paymentmethod}">
				<button>Update</button>
			</a>
			
			<form action="FuelOrderReqDeleteServlet" method="post">
			<input type="hidden" name="id" value="${fuel.id}"/>
                    <button type="submit"class="delete-btn" >Delete</button>
            </form>
			
		</td>
		
	</tr>
	</c:forEach>

</table>
<br>

    <form action="FuelOrderReqHome.jsp" method="get">
        <button type="submit">Add New Request</button>
    </form>

</body>
</html>