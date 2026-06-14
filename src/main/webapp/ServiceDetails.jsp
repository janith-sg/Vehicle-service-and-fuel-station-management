<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard</title>
  <link href="https://fonts.googleapis.com/css?family=Playfair+Display:700,900&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="Dashboardstyles.css">
  <link rel="stylesheet" href="createfuelbtn.css">
  <link rel="stylesheet" href="servicetable.css">
</head>
<body>
  <div class="dashboard-container">
    <div class="sidebar">
      <div class="profile-section">
        <a href="AdminProfileServlet" class="profile-photo-link">
          <img src="icon.png" alt="Profile" class="profile-photo">
        </a>
      </div>
      <div class="sidebar-buttons">
        <button type="button" class="nav-button" onclick="window.location.href='serviceGetallservlet'">
          Manage Vehicle Service Info
        </button>
        <button type="button" class="nav-button" onclick="window.location.href='fuelGetallservlet'">
          Manage Fuel Info
        </button>
        <button type="button" class="nav-button" onclick="window.location.href='sorry.jsp'">
          Manage Service Appointments
        </button>
        <button type="button" class="nav-button" onclick="window.location.href='sorry.jsp'">
          Manage Fuel Orders
        </button>
      </div>
      <button class="logout-btn" onclick="window.location.href='LogoutServlet'">Logout</button>
    </div>

    <div class="main-section">
      <div class="header">
        Admin Dashboard
      </div>
      <div class="topnav">
        <a href="homepage.jsp">Home</a>
        <a href="PublicServiceList">Fuel</a>
        <a href="PublicFuelListServlet">Vehicle Service</a>
        <a href="AboutUs.html">FAQ</a>
        <a href="ContactUs.html">About Us</a>
        <a href="FAQ.jsp">Contact Us</a>
      </div>
      <div class="content">
        <div class="top-bar">
          <button id="create-btn" class="create-btn" type="button"
            onclick="window.location.href='addvehicleservice.jsp';">+ Create</button>
        </div>

        <h2 class="centered-heading">Created Vehicle Service Information</h2>
<div class="search-bar-container">
        <input type="text" id="searchInput" placeholder="search..." onkeyup="filterTable()">
</div>
        <div class="table-container">
          <table class="modern-table" id="serviceTable">
            <tr>
              <th>Service ID</th>
              <th>Service Name</th>
              <th>Service Description</th>
              <th>Service Price</th>
              <th>Service Duration</th>
              <th>Available Since</th>
              <th>Action</th>
            </tr>
            <c:forEach var="services" items="${allservices}">
              <tr>
                <td>${services.service_id}</td>
                <td>${services.service_name}</td>
                <td>${services.service_description}</td>
                <td>${services.service_price}</td>
                <td>${services.service_duration}</td>
                <td>${services.available_since}</td>
                <td>
                  <div class="table-actions">
                    <a href="serviceupdate.jsp?service_id=${services.service_id }&service_name=${services.service_name}&service_description=${services.service_description}&service_price=${services.service_price}&service_duration=${services.service_duration}&available_since=${services.available_since}">
                      <button type="button" class="update-btn">Update</button>
                    </a>
                    <form action="deleteServiceservlet" method="post" style="display:inline;">
                      <input type="hidden" name="service_id" value="${services.service_id}" />
                      <button type="submit" class="delete-btn">Delete</button>
                    </form>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </table>
        </div>
      </div>
    </div>
  </div>
  <script>
    function filterTable() {
      var input, filter, table, tr, td, i, j, txtValue, found;
      input = document.getElementById("searchInput");
      filter = input.value.toUpperCase();
      table = document.getElementById("serviceTable");
      tr = table.getElementsByTagName("tr");

      // Loop through all table rows, except the first (header)
      for (i = 1; i < tr.length; i++) {
        td = tr[i].getElementsByTagName("td");
        found = false;
        for (j = 0; j < td.length - 1; j++) { // Exclude the last column (Action)
          if (td[j]) {
            txtValue = td[j].textContent || td[j].innerText;
            if (txtValue.toUpperCase().indexOf(filter) > -1) {
              found = true;
              break;
            }
          }
        }
        if (found) {
          tr[i].style.display = "";
        } else {
          tr[i].style.display = "none";
        }
      }
    }
  </script>
</body>
</html>
