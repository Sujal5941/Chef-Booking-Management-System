package com.r3sys.Project.ChefBooking;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class bookChef
 */
public class bookChef extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public bookChef() {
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
		
		int id = 0;
		int u_id = GetterSetter.getUid();
		System.out.println(u_id);
		int cid = Integer.parseInt(request.getParameter("c_id"));
		System.out.println(cid);
		String dated= request.getParameter("eventdate");
		java.sql.Date date = java.sql.Date.valueOf(dated);
		
		String EventLocation = request.getParameter("eventlocation");
		String status = "Pending";

		Connection con = DbConnection.connect();
		PreparedStatement psmt;
		try {
			psmt = con.prepareStatement("insert into bookings values(?,?,?,?,?,?)");
			
			psmt.setInt(1,id);
			psmt.setInt(2,u_id);
			psmt.setInt(3,cid);
			psmt.setDate(4,date);
			psmt.setString(5,EventLocation);
			psmt.setString(6,status);

			int i = psmt.executeUpdate();

			if(i>0)
			{
				response.sendRedirect("userdashboard.html");
				System.out.println("Waiting for the Chef to Confirm the Booking !");
			}
			else
			{
				System.out.println("Failed to send the Booking Request !");
				response.sendRedirect("error.html");
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}

		doGet(request, response);
		
		
	}

}
