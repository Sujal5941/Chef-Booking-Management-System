<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="com.r3sys.Project.ChefBooking.*"%>
<%@ page import="java.sql.*" %>    
    
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<%
	int uid= Integer.parseInt(request.getParameter("id"));
	String eventdatestr=request.getParameter("eventdate");
	java.sql.Date eventDate = java.sql.Date.valueOf(eventdatestr);
	
	Connection con = DbConnection.connect();
	PreparedStatement psmt;
	
	psmt = con.prepareStatement("Update bookings set b_status = 'Confirm' where u_id = ? and eventdate = ?");
	psmt.setInt(1,uid);
	psmt.setDate(2,eventDate);
	int i = psmt.executeUpdate();
	if(i>0)
	{
		System.out.println("Booking Confirm !");
		response.sendRedirect("chefAvailability.jsp");
	}
	else
	{
		System.out.println("Booking Fail !");
		response.sendRedirect("error.html");
	}
%>

</body>
</html>