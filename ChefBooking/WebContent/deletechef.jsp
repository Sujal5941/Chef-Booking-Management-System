<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.r3sys.Project.ChefBooking.*"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Delete Chef Profile</title>
<link rel="stylesheet" href="css/deletechef.css">
</head>
<body>
<div style="margin: 10px 0 10px 10px;">
    <a href="admindashboard.html"
       style="display: inline-block;
              padding: 6px 12px;
              background-color: #cc6600;
              color: white;
              border-radius: 4px;
              text-decoration: none;
              font-weight: bold;
              font-size: 14px;"
       onmouseover="this.style.backgroundColor='#994d00';"
       onmouseout="this.style.backgroundColor='#cc6600';">
        &#8592; Back
    </a>
</div>
<h2 class="heading">Delete Disapproved Chef Profiles</h2>

<form action="viewUser.jsp" method="get" class="search-form">
    <input type="text" name="search" placeholder="Enter Chef Name" class="search-box">
    <input type="submit" value="Search" class="search-button">
</form>

<%
Connection con = DbConnection.connect();
PreparedStatement psmt;
ResultSet rs;
String search = request.getParameter("search");

if (search != null) {
    psmt = con.prepareStatement("select * from chef where status = 'DisApproved' and c_name like ?");
    psmt.setString(1, "%" + search + "%");
    rs = psmt.executeQuery();
} else {
    psmt = con.prepareStatement("select * from chef where status = 'DisApproved'");
    rs = psmt.executeQuery();
}
%>

<table class="data-table">
    <tr>
        <th>Chef ID</th>
        <th>Chef Name</th>
        <th>Cuisine Speciality</th>
        <th>Chef Contact</th>
        <th>Chef Email</th>
        <th>Location</th>
        <th>Status</th>
        <th>Delete Chef Profile</th>
    </tr>

    <% while (rs.next()) { %>
    <tr>
        <td><%= rs.getInt(1) %></td>
        <td><%= rs.getString(2) %></td>
        <td><%= rs.getString(3) %></td>
        <td><%= rs.getString(4) %></td>
        <td><%= rs.getString(5) %></td>
        <td><%= rs.getString(6) %></td>
        <td><%= rs.getString(8) %></td>
        <td><a href="C_Delete.jsp?id=<%=rs.getInt(1)%>" class="delete-link">Delete</a></td>
    </tr>
    <% } %>
</table>

</body>
</html>
