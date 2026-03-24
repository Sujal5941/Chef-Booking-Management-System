<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="com.r3sys.Project.ChefBooking.*"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Browse Chefs</title>
    <link rel="stylesheet" href="css/browsechef.css">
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

	
<%
	Connection con = DbConnection.connect();
	PreparedStatement psmt;
	ResultSet rs;
%>

<form action="browseChef.jsp">
	<input type="text" name="c_search" placeholder="Enter Location to Browse chef">
	<input type="submit" value="Search">
</form>

<%
	String search = request.getParameter("c_search");

	if (search == null) {
		psmt = con.prepareStatement("select * from chef where status = 'Approved'");
		rs = psmt.executeQuery();
	
%>

<table class="chef-table" border="">
	<tr>
		<th>Chef ID</th>
		<th>Chef Name</th>
		<th>Cuisine Speciality</th>
		<th>Chef Contact</th>
		<th>Chef Email</th>
		<th>Chef Location</th>
		<th>Booking Chef</th>
	</tr>	
	
	<%
		while(rs.next()){
	%>
	<tr>
		<td><%=rs.getInt(1)%></td>
		<td><%=rs.getString(2)%></td>
		<td><%=rs.getString(3)%></td>
		<td><%=rs.getString(4)%></td>
		<td><%=rs.getString(5)%></td>
		<td><%=rs.getString(6)%></td>
		<td><a href = "bookchef.html">Booking</a></td>
	</tr>
	
	<%}}
	else if(search != null)
	{
		psmt = con.prepareStatement("select * from chef where status=? and c_location like ?");
		psmt.setString(1,"Approved");
		psmt.setString(2,"%" + search +"%");
		rs = psmt.executeQuery();
	%>
	
	<table class="chef-table" border="">
	<tr>
		<th>Chef ID</th>
		<th>Chef Name</th>
		<th>Cuisine Speciality</th>
		<th>Chef Contact</th>
		<th>Chef Email</th>
		<th>Chef Location</th>
		<th>Booking Chef</th>
	</tr>	
	
	<%
		while(rs.next()){
	%>
	<tr>
		<td><%=rs.getInt(1)%></td>
		<td><%=rs.getString(2)%></td>
		<td><%=rs.getString(3)%></td>
		<td><%=rs.getString(4)%></td>
		<td><%=rs.getString(5)%></td>
		<td><%=rs.getString(6)%></td>
		<td><a href = "bookchef.html">Booking</a></td>
	</tr>
	<%}} %>
	
	
	
</body>
</html>