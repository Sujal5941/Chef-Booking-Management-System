<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.r3sys.Project.ChefBooking.*"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>My Bookings</title>
    <link rel="stylesheet" type="text/css" href="css/mybookings.css">
</head>
<body>
<div style="margin: 10px 0 10px 10px;">
    <a href="userdashboard.html"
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
<div class="container">
    <h2>Your Chef Bookings</h2>
    <%
        Connection con = DbConnection.connect();
        PreparedStatement psmt;
        ResultSet rs;

        psmt = con.prepareStatement("select b.b_id, b.c_id, c.c_name, c.c_contact, c.c_email, b.eventdate, b.location, b.b_status from bookings b join chef c on b.c_id = c.c_id where b.u_id=?");
        psmt.setInt(1, GetterSetter.getUid());
        rs = psmt.executeQuery();
    %>

    <table>
        <tr>
            <th>Booking ID</th>
            <th>Chef ID</th>
            <th>Chef Name</th>
            <th>Contact</th>
            <th>Email</th>
            <th>Event Date</th>
            <th>Location</th>
            <th>Status</th>
        </tr>

        <% while(rs.next()) { %>
        <tr>
            <td><%= rs.getInt("b_id") %></td>
            <td><%= rs.getInt("c_id") %></td>
            <td><%= rs.getString("c_name") %></td>
            <td><%= rs.getString("c_contact") %></td>
            <td><%= rs.getString("c_email") %></td>
            <td><%= rs.getDate("eventdate") %></td>
            <td><%= rs.getString("location") %></td>
            <td><%= rs.getString("b_status") %></td>
        </tr>
        <% } %>
    </table>
</div>

</body>
</html>
