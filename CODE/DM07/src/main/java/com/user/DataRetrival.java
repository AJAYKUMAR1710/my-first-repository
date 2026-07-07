package com.user;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Database.Dbase;

/**
 * Servlet implementation class DataRetrival
 */
@WebServlet("/DataRetrival")
public class DataRetrival extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DataRetrival() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		
		String sql="select Orginal_data from file_uploads where file_name=? and rsa_private_key=? and aes_key=? ";
		
		String filename= request.getParameter("fname");
		String pubkey=request.getParameter("pubkey");
		String prikey=request.getParameter("prikey");
		
		try {
			Connection connection = Dbase.getConnection();
			PreparedStatement preparedStatement= connection.prepareStatement(sql);
			preparedStatement.setString(1, filename);
			preparedStatement.setString(2, prikey);
			preparedStatement.setString(3, pubkey);
			ResultSet resultSet= preparedStatement.executeQuery();
			if(resultSet.next())
			{
				String s=resultSet.getString(1);
				 response.getWriter().println("<h1>Original Data Retrieved Successfully</h1>");
		            response.getWriter().println("<div style='background-color: #f4f4f4; padding: 20px; border-radius: 8px; border: 1px solid #ddd;'>");
		            response.getWriter().println("<p><strong>File Data:</strong></p>");
		            response.getWriter().println("<pre>" + s + "</pre>");
		            response.getWriter().println("</div>");
			}
			else
			{
				response.getWriter().println("invalid Keys");
			}
		} catch (ClassNotFoundException | SQLException e) {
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
