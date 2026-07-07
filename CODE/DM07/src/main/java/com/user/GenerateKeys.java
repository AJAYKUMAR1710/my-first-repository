package com.user;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Database.Dbase;

/**
 * Servlet implementation class GenerateKeys
 */
@WebServlet("/GenerateKeys")
public class GenerateKeys extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public GenerateKeys() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
	
		
		    String id =request.getParameter("id") ;
		    String fname =request.getParameter("fname");

		  
		       try{
		    	   
		            Connection connection1 = Dbase.getConnection();
		            String sql1 = "select rsa_private_key,aes_key from file_uploads WHERE  file_name=?";
		            PreparedStatement preparedStatement1 = connection1.prepareStatement(sql1);
		            preparedStatement1.setString(1, fname);
		            ResultSet resultSet2= preparedStatement1.executeQuery();
		            while(resultSet2.next())
		            {
		            	System.out.println(resultSet2);
		            	String pubkey= resultSet2.getString(1);
		            	String prikey= resultSet2.getString(2);
		            	
		            	
		            	
		            	String update="update request set Publickey=?,rsapkey=? where filename=? and status='accepted'";
		            	preparedStatement1= connection1.prepareStatement(update);
		            	preparedStatement1.setString(2, pubkey);
		            	preparedStatement1.setString(1, prikey);
		            	preparedStatement1.setString(3, fname);
		            	int result= preparedStatement1.executeUpdate();
		            	if(result!=0)
		            	{
		            		response.getWriter().println("Keys Generated Successfullyy....");
		            	}
		            	else
		            	{
		            		response.getWriter().println("Keys Generation Failed");
		            	}
		            
		   } }catch(Exception e){
			   e.printStackTrace();
			   
		   }
	
	
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		
		
	}

}
