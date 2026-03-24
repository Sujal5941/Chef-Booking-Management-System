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
 * Servlet implementation class RegisterChef
 */
public class RegisterChef extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisterChef() {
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
		String name = request.getParameter("chefname");
		String num = request.getParameter("chefnumber");
		String cuspecial = request.getParameter("cuisineSpecial");
		String email = request.getParameter("chefemail");
		String location = request.getParameter("chefloc");
		String password = request.getParameter("chefpass");
		
		Connection con = DbConnection.connect();
		
		PreparedStatement psmt;
		try {
			psmt = con.prepareStatement("insert into chef values(?,?,?,?,?,?,?,?)");
			psmt.setInt(1,id);
			psmt.setString(2, name);
			psmt.setString(3, cuspecial);
			psmt.setString(4,num);
			psmt.setString(5, email);
			psmt.setString(6, location);
			psmt.setString(7,password);
			psmt.setString(8,"Pending");
			
			int i = psmt.executeUpdate();
			if(i>0)
			{
				System.out.println("Chef Register Successfully");
				response.sendRedirect("chefLogin.html");
			}
			else
			{
				System.out.println("Chef Failed to Register !");
				response.sendRedirect("error.html");
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
