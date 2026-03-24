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
 * Servlet implementation class UserLogin
 */
public class UserLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserLogin() {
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
		doGet(request, response);
		
		String u_email = request.getParameter("useremail");
		String u_password =request.getParameter("userpass");
		
		Connection con = DbConnection.connect();
		
		PreparedStatement psmt;
		
		try {
			psmt = con.prepareStatement("select * from user where u_email =? and u_password =?");
			psmt.setString(1, u_email);
			psmt.setString(2, u_password);
			ResultSet rs = psmt.executeQuery();

			if(rs.next())
			{
				int u_id = rs.getInt("u_id");
				GetterSetter.setUid(u_id);
				System.out.println("User Login Successfully !");
				response.sendRedirect("userdashboard.html");
			}
			else
			{
				System.out.println("User Login Failed !");
				response.sendRedirect("error.html");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
