<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page import="com.r3sys.Project.ChefBooking.*"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Chef Profile</title>
    <link rel="stylesheet" type="text/css" href="css/chefprofile.css">
</head>
<body>

<div class="profile-container">
    <h2>Chef Profile</h2>

    <%
        Connection con = DbConnection.connect();
        PreparedStatement psmt = con.prepareStatement("select * from chef where c_id = ?");
        psmt.setInt(1, GetterSetter.getCid());
        ResultSet rs = psmt.executeQuery();
        while (rs.next()) {
    %>

    <table class="profile-table">
        <tr>
            <th>Chef ID</th>
            <td><%= rs.getInt("c_id") %></td>
        </tr>
        <tr>
            <th>Name</th>
            <td><%= rs.getString("c_name") %></td>
        </tr>
        <tr>
            <th>Cuisine Speciality</th>
            <td><%= rs.getString("cuisineSpeciality") %></td>
        </tr>
        <tr>
            <th>Contact</th>
            <td><%= rs.getString("c_contact") %></td>
        </tr>
        <tr>
            <th>Email</th>
            <td><%= rs.getString("c_email") %></td>
        </tr>
        <tr>
            <th>Location / Address</th>
            <td><%= rs.getString("c_location") %></td>
        </tr>
        <tr>
            <th>Status</th>
            <td><%= rs.getString("status") %></td>
        </tr>
    </table>

    <%
        }
    %>

    <a href="chefdashboard.html" class="back-link">Back to Dashboard</a>
</div>

</body>
</html>
