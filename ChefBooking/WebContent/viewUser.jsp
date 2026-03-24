<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    
<%@ page import="com.r3sys.Project.ChefBooking.*"%>
<%@ page import="java.sql.*" %>    

<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<title>View Users</title>
<link rel="stylesheet" type="text/css" href="css/viewuser.css">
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

<div class="container">
    <h2>User Details</h2>

    <form action="viewUser.jsp" method="get">
        <input type="text" name="search" placeholder="Enter User Name">
        <input type="submit" value="Search">
    </form>

    <%
    Connection con = DbConnection.connect();
    PreparedStatement psmt;
    ResultSet rs;

    String search = request.getParameter("search");

    if (search != null) {
        psmt = con.prepareStatement("select * from user where u_name like ?");
        psmt.setString(1, "%" + search + "%");
        rs = psmt.executeQuery();
    } else {
        psmt = con.prepareStatement("select * from user");
        rs = psmt.executeQuery();
    }
    %>

    <table>
        <tr>
            <th>User ID</th>
            <th>User Name</th>
            <th>Contact</th>
            <th>Address</th>
            <th>Email</th>
        </tr>

        <% while (rs.next()) { %>
        <tr>
            <td><%= rs.getInt(1) %></td>
            <td><%= rs.getString(2) %></td>
            <td><%= rs.getString(3) %></td>
            <td><%= rs.getString(4) %></td>
            <td><%= rs.getString(5) %></td>
        </tr>
        <% } %>
    </table>
</div>

</body>
</html>
