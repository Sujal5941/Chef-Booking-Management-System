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
 * Servlet implementation class ChefLogin
 */
public class ChefLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ChefLogin() {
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
		
		String c_email = request.getParameter("chefemail");
		String c_password =request.getParameter("chefpass");
		
		Connection con = DbConnection.connect();
		
		PreparedStatement psmt;
		
		try {
			psmt = con.prepareStatement("select * from chef where c_email =? and c_password =?");
			psmt.setString(1, c_email);
			psmt.setString(2, c_password);
			ResultSet rs = psmt.executeQuery();

			if(rs.next())
			{
				int c_id = rs.getInt("c_id");
				GetterSetter.setCid(c_id);
				System.out.println("Chef Login Successfully !");
				response.sendRedirect("chefdashboard.html");
			}
			else
			{
				System.out.println("Chef Login Failed !");
				response.sendRedirect("error.html");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
				
		
	
		
	}

}
