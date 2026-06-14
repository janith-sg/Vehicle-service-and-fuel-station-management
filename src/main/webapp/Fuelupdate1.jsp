<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" type="text/css" href="styles/fuelupdate.css">
</head>
<body>
<%
    String id = request.getParameter("id");
    String vehiclenumber = request.getParameter("vehiclenumber");
    String fueltype = request.getParameter("fueltype");
    String quantity = request.getParameter("quantity");
    String mobilenumber = request.getParameter("mobilenumber");
    String paymentmethod = request.getParameter("paymentmethod");
%>
<h2>Fuel Request Table</h2>
<form action="FuelOrderReqUpdateServlet" method="post">
    <table>
     <tr>
      <td>ID:</td>
      <td><input type="text" name="id" value="<%=id%>" readonly></td>
    </tr>
      <tr>
        <td>Vehicle Number:</td>
        <td><input type="text" name="vehiclenumber" value="<%=vehiclenumber%>"required></td>
      </tr>

      <tr>
        <td>Fuel Type:</td>
        <td>
          <select name="fueltype" required>
            <option value="">--Select Fuel Type--</option>
            <option value="Petrol 92" <%= "Petrol 92".equals(fueltype) ? "selected" : "" %>>Petrol 92</option>
            <option value="Petrol 95" <%= "Petrol 95".equals(fueltype) ? "selected" : "" %>>Petrol 95</option>
            <option value="Diesel" <%= "Diesel".equals(fueltype) ? "selected" : "" %>>Diesel</option>
            <option value="Super Diesel" <%= "Super Diesel".equals(fueltype) ? "selected" : "" %>>Super Diesel</option>
          </select>
        </td>
      </tr>

      <tr>
        <td>Quantity (Liters):</td>
        <td><input type="number" name="quantity"value="<%=quantity%>" min="1" required></td>
      </tr>

      <tr>
        <td>Mobile Number:</td>
        <td>
          <input type="tel" name="mobilenumber"value="<%=mobilenumber%>" pattern="[0-9]{10}" required placeholder="Enter 10-digit number">
        </td>
      </tr>

      <tr>
        <td>Payment Method:</td>
        <td>
          <select name="paymentmethod" required>
            <option value="">--Select Payment Method--</option>
            <option value="Cash" <%= "Cash".equals(paymentmethod) ? "selected" : "" %>>Cash</option>
            <option value="Card" <%= "Card".equals(paymentmethod) ? "selected" : "" %>>Card</option>
            <option value="Online" <%= "Online".equals(paymentmethod) ? "selected" : "" %>>Online</option>
          </select>
        </td>
      </tr>

      <tr>
        <td colspan="2"><input type="submit" value="Submit Request"></td>
      </tr>
    </table>
  </form>

</body>
</html>