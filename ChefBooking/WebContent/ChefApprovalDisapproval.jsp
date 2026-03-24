<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ page import="com.r3sys.Project.ChefBooking.*"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Chef Approval/Disapproval</title>

<!-- ✅ Link your CSS file -->
<link rel="stylesheet" type="text/css" href="css/chefApprovedDisapproved.css">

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

<%
	Connection con = DbConnection.connect();
	PreparedStatement psmt;
	ResultSet rs;
%>	

<!-- Search Form -->
<form action="ChefApprovalDisapproval.jsp">
	<input type="text" name="search" placeholder="Enter Chef Name">
	<input type="submit" value="Search">
</form>

<%
	String c_search = request.getParameter("search");

	if (c_search == null) {
		psmt = con.prepareStatement("select * from chef ");
		rs = psmt.executeQuery();
%>

<table class="chef-table" border="">
	<tr>
		<th>Chef ID</th>
		<th>Chef Name</th>
		<th>Cuisine Speciality</th>
		<th>Chef Contact</th>
		<th>Chef Email</th>
		<th>Location</th>
		<th>Chef Password</th>
		<th>Approved</th>
		<th>DisApproved</th>
		<th>Status</th>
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
		<td><%=rs.getString(7)%></td>
		<td><a href="ApprovedChef.jsp?id=<%=rs.getInt(1)%>">Approve</a></td>
		<td><a href="DisApprovedChef.jsp?id=<%=rs.getInt(1)%>">Disapprove</a></td>
		<td><%=rs.getString(8)%></td>
	</tr>
	<% } } else { %>

<%
	psmt = con.prepareStatement("select * from chef where c_name like ?");
	psmt.setString(1, "%" + c_search + "%");
	rs = psmt.executeQuery();
%>

<table class="chef-table" border="">
	<tr>
		<th>Chef ID</th>
		<th>Chef Name</th>
		<th>Cuisine Speciality</th>
		<th>Chef Contact</th>
		<th>Chef Email</th>
		<th>Chef Password</th>
		<th>Approved</th>
		<th>DisApproved</th>
		<th>Status</th>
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
		<td><a href="ApprovedChef.jsp?id=<%=rs.getInt(1)%>">Approve</a></td>
		<td><a href="DisApprovedChef.jsp?id=<%=rs.getInt(1)%>">Disapprove</a></td>
		<td><%=rs.getString(7)%></td>
	</tr>
	<% } } %>
</table>

</body>
</html>
