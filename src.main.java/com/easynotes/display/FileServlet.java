package com.easynotes.display;

import java.io.*;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/FileServlet")
public class FileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String fileIdParam = request.getParameter("id");

        if (fileIdParam == null || fileIdParam.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing file ID.");
            return;
        }

        int fileId = Integer.parseInt(fileIdParam);

        try (Connection con = getConnection()) {
            String sql = "SELECT filename, filepath, filetype FROM uploadfiles WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, fileId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                String fileName = rs.getString("filename");
                String filePath = rs.getString("filepath");
                String fileType = rs.getString("filetype");
                System.out.println("file name"+fileName); 
                System.out.println("file path"+filePath); 
System.out.println("file type"+fileType); 

                
                File file = new File(filePath);
                System.out.println("file paths"+file); 
                if (!file.exists()) {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found on the server.");
                    return;
                }

                response.setContentType(fileType);
                response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");

                try (FileInputStream fis = new FileInputStream(file);
                     OutputStream out = response.getOutputStream()) {
                    byte[] buffer = new byte[4096];
                    int bytesRead;
                    while ((bytesRead = fis.read(buffer)) != -1) {
                        out.write(buffer, 0, bytesRead);
                    }
                }
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found in database.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error: " + e.getMessage());
        }
    }

    private Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("oracle.jdbc.driver.OracleDriver");
        return DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "elearn", "123");
    }
}
