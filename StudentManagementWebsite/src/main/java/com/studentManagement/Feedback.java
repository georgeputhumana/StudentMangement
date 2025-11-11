
package com.studentManagement;

import java.sql.Connection;
import java.io.IOException;
import java.sql.*;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;


	public class Feedback extends HttpServlet {
	  protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    String userType = request.getParameter("userType");
	    String username = request.getParameter("username");
	    String message = request.getParameter("message");
	    
	    
	    System.out.println("Form submitted:");
	    System.out.println("userType: " + userType);
	    System.out.println("username: " + username);
	    System.out.println("message: " + message);


	    try (Connection con = DBCon.getConnection()) {
	      PreparedStatement stmt = con.prepareStatement("INSERT INTO feedback (user_type, username, message) VALUES (?, ?, ?)");
	      stmt.setString(1, userType);
	      stmt.setString(2, username);
	      stmt.setString(3, message);
	      stmt.executeUpdate();
	    } catch (SQLException e) {
	      e.printStackTrace();
	    }

	    response.sendRedirect("thankyou.jsp");
	  }
	}

