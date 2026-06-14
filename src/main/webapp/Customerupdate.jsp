<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Service Request</title>
<link rel="stylesheet" type="text/css" href="styles/serviceupdate.css">
</head>
<body>
<%
    String id = request.getParameter("id");
    String vehiclenumber = request.getParameter("vehiclenumber");
    String vehicletype = request.getParameter("vehicletype");
    String servicetype = request.getParameter("servicetype");
    String additionalnotes = request.getParameter("additionalnotes");
    String mobilenumber = request.getParameter("mobilenumber");
%>

<h2>Update Service Request</h2>
<form action="CustomerServiceReqUpdateServlet" method="post">
  <table>
    <tr>
      <td>ID:</td>
      <td><input type="text" name="id" value="<%=id%>" readonly></td>
    </tr>

    <tr>
      <td>Vehicle Number:</td>
      <td><input type="text" name="vehiclenumber" value="<%=vehiclenumber%>" required></td>
    </tr>

    <tr>
      <td>Vehicle Type:</td>
      <td>
        <select name="vehicletype" required>
          <option value="">--Select Type--</option>
          <option value="Car" <%= "Car".equals(vehicletype) ? "selected" : "" %>>Car</option>
          <option value="Bike" <%= "Bike".equals(vehicletype) ? "selected" : "" %>>Bike</option>
          <option value="Van" <%= "Van".equals(vehicletype) ? "selected" : "" %>>Van</option>
          <option value="Other" <%= "Other".equals(vehicletype) ? "selected" : "" %>>Other</option>
        </select>
      </td>
    </tr>

    <tr>
      <td>Service Type:</td>
      <td>
        <select name="servicetype" required>
          <option value="">--Select Service--</option>
          <option value="Normal Service" <%= "Normal Service".equals(servicetype) ? "selected" : "" %>>Normal Service</option>
          <option value="Full Service" <%= "Full Service".equals(servicetype) ? "selected" : "" %>>Full Service</option>
          <option value="Repair" <%= "Repair".equals(servicetype) ? "selected" : "" %>>Repair</option>
        </select>
      </td>
    </tr>

    <tr>
      <td>Additional Notes:</td>
      <td>
        <textarea name="additionalnotes" rows="4" cols="40" placeholder="Any special requests..."><%=additionalnotes%></textarea>
      </td>
    </tr>

    <tr>
      <td>Mobile Number:</td>
      <td>
        <input type="tel" name="mobilenumber" value="<%=mobilenumber%>" pattern="[0-9]{10}" required placeholder="Enter 10-digit number">
      </td>
    </tr>

    <tr>
      <td colspan="2"><input type="submit" value="Update Request"></td>
    </tr>
  </table>
</form>
</body>
</html>