<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="com.r3sys.Project.ChefBooking.*"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Bookings(chef)</title>
<link rel="stylesheet" type="text/css" href="css/viewbookings.css">
</head>
<body>

<div style="margin: 10px 0 10px 10px;">
    <a href="chefdashboard.html"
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
    <form class="search-form" action="ViewBookings.jsp">
        <input type="text" name="search" placeholder="Enter User Name">
        <input type="submit" value="Search">
    </form>

<%
	Connection con = DbConnection.connect();
	PreparedStatement psmt;
	ResultSet rs;

	String c_search = request.getParameter("search");

	if (c_search != null) {
		psmt = con.prepareStatement("SELECT b.b_id, b.u_id, b.eventdate, b.location, b.b_status, u.u_name, u.u_contact, u.u_email FROM bookings b JOIN user u ON b.u_id = u.u_id WHERE b.c_id = ? AND b_status = ? AND u.u_name LIKE ?");
		psmt.setInt(1, GetterSetter.getCid());
		psmt.setString(2, "Confirm");
		psmt.setString(3, "%" + c_search + "%");
		rs = psmt.executeQuery();
%>

    <table class="booking-table">
        <tr>
            <th>Booking ID</th>
            <th>User ID</th>
            <th>User Name</th>
            <th>Contact</th>
            <th>Email</th>
            <th>Event Date</th>
            <th>Location</th>
            <th>Status</th>
        </tr>
<%
		while (rs.next()) {
%>
        <tr>
            <td><%= rs.getInt("b_id") %></td>
            <td><%= rs.getInt("u_id") %></td>
            <td><%= rs.getString("u_name") %></td>
            <td><%= rs.getString("u_contact") %></td>
            <td><%= rs.getString("u_email") %></td>
            <td><%= rs.getDate("eventdate") %></td>
            <td><%= rs.getString("location") %></td>
            <td><%= rs.getString("b_status") %></td>
        </tr>
<%
		}
%>
    </table>

<%
	} else {
		psmt = con.prepareStatement("SELECT b.b_id, b.u_id, b.eventdate, b.location, b.b_status, u.u_name, u.u_contact, u.u_email FROM bookings b JOIN user u ON b.u_id = u.u_id WHERE b.c_id = ? AND b_status = ?");
		psmt.setInt(1, GetterSetter.getCid());
		psmt.setString(2, "Confirm");
		rs = psmt.executeQuery();
%>

    <table class="booking-table">
        <tr>
            <th>Booking ID</th>
            <th>User ID</th>
            <th>User Name</th>
            <th>Contact</th>
            <th>Email</th>
            <th>Event Date</th>
            <th>Location</th>
            <th>Status</th>
        </tr>
<%
		while (rs.next()) {
%>
        <tr>
            <td><%= rs.getInt("b_id") %></td>
            <td><%= rs.getInt("u_id") %></td>
            <td><%= rs.getString("u_name") %></td>
            <td><%= rs.getString("u_contact") %></td>
            <td><%= rs.getString("u_email") %></td>
            <td><%= rs.getDate("eventdate") %></td>
            <td><%= rs.getString("location") %></td>
            <td><%= rs.getString("b_status") %></td>
        </tr>
<%
		}
%>
    </table>
<% } %>
</div>

</body>
</html>
