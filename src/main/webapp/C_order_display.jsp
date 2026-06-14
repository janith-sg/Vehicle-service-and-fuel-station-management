<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Order Create</title>
    <script src="order_create.js"></script>
    <link rel="stylesheet" href="CSS/C_order_display.css">
</head>
<body>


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
                           
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>
