package com.easynotes.controller;
import java.io.*;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.sql.*;
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    
    /**
	 * 
	 */
	private static final long serialVersionUID = 1L;
	// Database credentials
    static final String DB_URL = "jdbc:oracle:thin:@localhost:1521:xe"; // Your DB URL here
    static final String DB_USER = "elearn";
    static final String DB_PASSWORD = "123";
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get form data
        String name = request.getParameter("rname");
        String mobile = request.getParameter("rnumber");
        String college = request.getParameter("rcollege");
        String password = request.getParameter("rpassword");
        
        // Database connection
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            // Register JDBC driver
            Class.forName("oracle.jdbc.OracleDriver");

            // Open a connection
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASSWORD);

            // SQL query to insert data
            String sql = "INSERT INTO usersregister (NAME, MOBILE, COLLEGE, PASSWORD) VALUES (?, ?, ?, ?)";
            
            // Create PreparedStatement
            stmt = conn.prepareStatement(sql);
            
            // Set values for the placeholders
            stmt.setString(1, name);
            stmt.setString(2, mobile);
            stmt.setString(3, college);
            stmt.setString(4, password);
            
            // Execute the query
            int rowsInserted = stmt.executeUpdate();
            
            // Check if the insertion was successful
            if (rowsInserted > 0) {
                response.sendRedirect("index.html");  // Redirect to a success page
            } else {
                response.sendRedirect("error.html");  // Redirect to an error page
            }
            
        } catch (SQLException se) {
            // Handle errors for JDBC
            se.printStackTrace();
            response.sendRedirect("error.html");
        } catch (Exception e) {
            // Handle errors for Class.forName
            e.printStackTrace();
            response.sendRedirect("error.html");
        } finally {
            // Clean up resources
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (SQLException se) {
                se.printStackTrace();
            }
        }
    }
}
