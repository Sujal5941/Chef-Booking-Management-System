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


	int id = Integer.parseInt(request.getParameter("id"));
	Connection con = DbConnection.connect();
	PreparedStatement psmt = con.prepareStatement("Delete from chef where c_id = ?");
	psmt.setInt(1,id);
	int i = psmt.executeUpdate();
	if(i>0)
	{
		System.out.println("Chef Profile Deleted Successfully !");
		response.sendRedirect("deletechef.jsp");
	}
	else
	{
		System.out.println("Failed to Delete the Chef Profile !");
		response.sendRedirect("error.html");
	}
	
%>

</body>
</html>