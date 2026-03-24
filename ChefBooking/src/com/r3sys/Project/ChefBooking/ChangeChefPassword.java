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
 * Servlet implementation class ChangeChefPassword
 */
public class ChangeChefPassword extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ChangeChefPassword() {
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
		int cid = GetterSetter.getCid();
		if(cid != 0)
		{
			Connection con = DbConnection.connect();
			try {
				psmt = con.prepareStatement("select * from chef where c_id = ?");
				psmt.setInt(1, cid);
				
				 rs = psmt.executeQuery();
				 
				 while(rs.next())
				 {
					 oldpass = rs.getString("c_password");
					 System.out.println(oldpass);
					 
					 if(oldpass.equals(o_pass))
					 {
						 psmt = con.prepareStatement("Update chef set c_password = ? where c_id = ?");
						 psmt.setString(1,n_pass);
						 psmt.setInt(2, cid);
						 
						 
						 int i =psmt.executeUpdate();
						 if(i>0)
						 {
							 System.out.println("Password Change Successfully !");
							 response.sendRedirect("chefLogin.html");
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
