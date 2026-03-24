<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

<form action ="ChefNotify">
	<h3>Chef Notification</h3>
	<textarea placeholder="Enter Notification for the Chef"></textarea>
	
	<label>Enter Date</label>
	<input type="date" name="c_date">
	
	<input type="submit" value ="submit">
	<br>
</form>	
<form type="UserNotify">	
	<h3>User Notification</h3>
	<textarea placeholder="Enter Notification for the User"></textarea>
	
	<label>Enter Date</label>
	<input type="date" name="c_date">
	
	<input type="submit" value ="submit">
	
</form>

</body>
</html>