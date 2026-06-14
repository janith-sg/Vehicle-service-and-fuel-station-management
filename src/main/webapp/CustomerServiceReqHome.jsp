<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Service Request Form</title>
  <link rel="stylesheet" type="text/css" href="styles/serviceaddnewreq.css">

  <script>
    function validateForm() {
      const notes = document.forms[0]["additionalnotes"].value.trim();

      if (notes.length < 10) {
        alert("Additional Notes must be at least 10 characters long.");
        return false; // Prevent form submission
      }

      return true; // Allow form submission
    }
  </script>
</head>
<body>

  <h2>Vehicle Service Request Form</h2>

  <form action="CustomerServiceReqInsertServlet" method="post" onsubmit="return validateForm();">
    <table>
      <tr>
        <td>Vehicle Number:</td>
        <td><input type="text" name="vehiclenumber" required></td>
      </tr>

      <tr>
        <td>Vehicle Type:</td>
        <td>
          <select name="vehicletype" required>
            <option value="">--Select Type--</option>
            <option value="Car">Car</option>
            <option value="Bike">Bike</option>
            <option value="Van">Van</option>
            <option value="Other">Other</option>
          </select>
        </td>
      </tr>

      <tr>
        <td>Service Type:</td>
        <td>
          <select name="servicetype" required>
            <option value="">--Select Service--</option>
            <option value="Normal Service">Normal Service</option>
            <option value="Full Service">Full Service</option>
            <option value="Repair">Repair</option>
          </select>
        </td>
      </tr>

      <tr>
        <td>Additional Notes:</td>
        <td>
          <textarea name="additionalnotes" rows="4" cols="40" placeholder="Any special requests..." required></textarea>
        </td>
      </tr>

      <tr>
        <td>Mobile Number:</td>
        <td>
          <input type="tel" name="mobilenumber" pattern="[0-9]{10}" required placeholder="Enter 10-digit number">
        </td>
      </tr>

      <tr>
        <td colspan="2"><input type="submit" value="Submit Request"></td>
      </tr>
    </table>
  </form>

</body>
</html>