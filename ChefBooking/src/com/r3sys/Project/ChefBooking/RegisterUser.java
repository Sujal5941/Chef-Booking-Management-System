package com.r3sys.Project.ChefBooking;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class RegisterUser
 */
public class RegisterUser extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisterUser() {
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
		
		int id=0;
		String name = request.getParameter("username");
		long num = Long.parseLong(request.getParameter("usernumber"));
		System.out.println(num);
		String address = request.getParameter("useraddress");
		System.out.println(address);
		String email = request.getParameter("useremail");
		String password = request.getParameter("userpass");
		
		Connection con = DbConnection.connect();
		
		PreparedStatement psmt;
		try {
			psmt = con.prepareStatement("insert into user values(?,?,?,?,?,?)");
			psmt.setInt(1,id);
			psmt.setString(2, name);
			psmt.setLong(3,num);
			psmt.setString(4, address);
			psmt.setString(5, email);
			psmt.setString(6,password);
			
			int i = psmt.executeUpdate();
			if(i>0)
			{
				System.out.println("User Register Successfully");
				response.sendRedirect("userlogin.html");
			}
			else
			{
				System.out.println("User Failed to Register !");
				response.sendRedirect("error.html");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

}
