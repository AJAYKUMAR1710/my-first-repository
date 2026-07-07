package com.user;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Database.Dbase;



/**
 * Servlet implementation class UserRegister
 */
@WebServlet("/UserRegister")
public class UserRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserRegister() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
		String name= request.getParameter("name");
		String emailid= request.getParameter("emailid");
		String password= request.getParameter("password");
		String gender= request.getParameter("gender");
		long mobileno=Long.parseLong(request.getParameter("mobileno"));
		String address= request.getParameter("address");
		
		
		//String url="jdbc:mysql://localhost:3306/dm07?user=root && password=root";
		String insert="insert into uregister(name,emailid,password,gender,mobilenumber,address) values(?,?,?,?,?,?)";
		
		try {
			Connection connection=Dbase.getConnection();
			PreparedStatement preparedStatement= connection.prepareStatement(insert);
			preparedStatement.setString(1, name);
			preparedStatement.setString(2, emailid);
			preparedStatement.setString(3, password);
			preparedStatement.setString(4, gender);
			preparedStatement.setLong(5, mobileno);
			preparedStatement.setString(6, address);
			int result= preparedStatement.executeUpdate();
			if(result!=0)
			{
				response.sendRedirect("ULogin.html");
			}
			else
			{
				response.sendRedirect("UserRegister.html");
			}
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
