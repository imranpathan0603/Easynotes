package com.easynotes.controller;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

@WebServlet("/UploadServlet")
@MultipartConfig(maxFileSize = 16177215) // 16MB max file size
public class UploadServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false); 
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.html");
            return;
        }

        int userId = (int) session.getAttribute("userId"); 
        String department = request.getParameter("department");
        String topic = request.getParameter("topic");
        Part filePart = request.getPart("file");

        if (filePart == null || filePart.getSize() == 0) {
            response.getWriter().println("Error: No file selected.");
            return;
        }

        String fileName = filePart.getSubmittedFileName();
        String fileType = filePart.getContentType();
        InputStream fileContent = filePart.getInputStream(); // ✅ Get InputStream for BLOB

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "elearn", "123");

            // ✅ Modified SQL to include FILE_DATA (BLOB)
            String sql = "INSERT INTO uploadfiles (ID, DEPARTMENT, TOPIC, UPLOADER, FILENAME, FILEPATH, FILETYPE, FILE_DATA, UPLOAD_DATE) " +
                         "VALUES (UPLOAD_SEQ.NEXTVAL, ?, ?, ?, ?, ?, ?, ?, SYSTIMESTAMP)";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, department);
            ps.setString(2, topic);
            ps.setInt(3, userId);
            ps.setString(4, fileName);
            ps.setString(5, "uploads/" + fileName); 
            ps.setString(6, fileType);
            ps.setBinaryStream(7, fileContent, (int) filePart.getSize()); // ✅ Set BLOB data

            int row = ps.executeUpdate();
            con.close();

            if (row > 0) {
                response.sendRedirect("display.jsp");
            } else {
                response.getWriter().println("File upload failed.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Database error: " + e.getMessage());
        }
    }
}
