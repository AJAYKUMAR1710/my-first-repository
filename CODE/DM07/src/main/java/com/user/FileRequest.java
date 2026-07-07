package com.user;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.websocket.Session;

import com.Database.Dbase;

/**
 * Servlet implementation class FileRequest
 */
@WebServlet("/FileRequest")
public class FileRequest extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FileRequest() {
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
		//doGet(request, response);
		HttpSession session=request.getSession();
	    String user=(String)session.getAttribute("uemail"); 
		String filename=request.getParameter("filename");
		
		String sql="insert into request(user,filename,status,publickey,rsapkey) values(?,?,?,?,?)";
		try {
			Connection connection = Dbase.getConnection();
			PreparedStatement preparedStatement= connection.prepareStatement(sql);
			preparedStatement.setString(1, user);
			preparedStatement.setString(2, filename);
			preparedStatement.setString(3, "Pending");
			preparedStatement.setString(4, "Aespublickey");
			preparedStatement.setString(5, "RsaPkey");
			int result= preparedStatement.executeUpdate();
			if(result!=0)
			{
				response.getWriter().println("Request Sent Successfully.....");
			}
			else
			{
				response.getWriter().println("Request Failed");
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
	}

}
