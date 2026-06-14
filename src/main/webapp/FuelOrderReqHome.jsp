<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Fuel Order Request Form</title>
  <link rel="stylesheet" type="text/css" href="styles/fueladdnewreq.css">
</head>
<body>

  <h2>Fuel Order Request Form</h2>

  <form action="FuelOrderReqInsertServlet" method="post">
    <table>
      <tr>
        <td>Vehicle Number:</td>
        <td><input type="text" name="vehiclenumber" required></td>
      </tr>

      <tr>
        <td>Fuel Type:</td>
        <td>
          <select name="fueltype" required>
            <option value="">--Select Fuel Type--</option>
            <option value="Petrol 92">Petrol 92</option>
            <option value="Petrol 95">Petrol 95</option>
            <option value="Diesel">Diesel</option>
            <option value="Super Diesel">Super Diesel</option>
          </select>
        </td>
      </tr>

      <tr>
        <td>Quantity (Liters):</td>
        <td><input type="number" name="quantity" min="1" required></td>
      </tr>

      <tr>
        <td>Mobile Number:</td>
        <td>
          <input type="tel" name="mobilenumber" pattern="[0-9]{10}" required placeholder="Enter 10-digit number">
        </td>
      </tr>

      <tr>
        <td>Payment Method:</td>
        <td>
          <select name="paymentmethod" required>
            <option value="">--Select Payment Method--</option>
            <option value="Cash">Cash</option>
            <option value="Card">Card</option>
            <option value="Online">Online</option>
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
