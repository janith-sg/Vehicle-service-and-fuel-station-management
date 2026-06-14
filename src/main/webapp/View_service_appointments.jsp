<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>   
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="readapp.css">
</head>
<body>
    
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
          </tr>
          <c:forEach var="appointment" items="${viewappointment}">
            <tr>
              <td>${appointment.appointment_id}</td>
              <td>${appointment.vehicle_number}</td>
              <td>${appointment.vehicle_type}</td>
              <td>${appointment.service_type}</td>
              <td>${appointment.staff_id}</td>
              <td>${appointment.appointment_date}</td>
              <td>${appointment.appointment_time}</td>
              <td>${appointment.description}</td>
            </tr>
          </c:forEach>
        </table>
      </div>
  
</body>
</html>











