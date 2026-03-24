package com.r3sys.Project.ChefBooking;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class ChangeUserPass
 */
public class ChangeUserPass extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ChangeUserPass() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		ResultSet rs;
		PreparedStatement psmt;
		String oldpass;
		
		String o_pass = request.getParameter("oldpass");
		String n_pass = request.getParameter("newpass");
		int uid = GetterSetter.getUid();
		if(uid != 0)
		{
			Connection con = DbConnection.connect();
			try {
				psmt = con.prepareStatement("select * from user where u_id = ?");
				psmt.setInt(1, uid);
				
				 rs = psmt.executeQuery();
				 
				 while(rs.next())
				 {
					 oldpass = rs.getString("u_password");
					 System.out.println(oldpass);
					 
					 if(oldpass.equals(o_pass))
					 {
						 psmt = con.prepareStatement("Update user set u_password = ? where u_id = ?");
						 psmt.setString(1,n_pass);
						 psmt.setInt(2, uid);
						 
						 
						 int i =psmt.executeUpdate();
						 if(i>0)
						 {
							 System.out.println("Password Change Successfully !");
							 response.sendRedirect("userlogin.html");
						 }
						 else
						 {
							 System.out.println("Failed to Change Password !");
						 }
					 }
					 else
					 {
						System.out.println("Enter Old Password Doesnot Match with Old Password !"); 
					 }
				 }
				 	 
				
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		else
		{
			System.out.println("Login Before Changing Password !");
		}
		
		doGet(request, response);
	}

}
