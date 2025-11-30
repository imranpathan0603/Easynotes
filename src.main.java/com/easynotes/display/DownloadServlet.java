package com.easynotes.display;

import java.io.*;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/DownloadServlet")
public class DownloadServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String fileIdParam = request.getParameter("id");

		if (fileIdParam == null || fileIdParam.isEmpty()) {
			response.getWriter().println("invalid request:  id is missing!");
			return;
		}

		int fileId;
		try {
			fileId = Integer.parseInt(fileIdParam);
		} catch (NumberFormatException e) {
			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid file ID.");
			return;
		}

		try (Connection con = getConnection()) {
			String sql = "SELECT filename, file_data FROM uploadfiles WHERE id=?";
			try (PreparedStatement ps = con.prepareStatement(sql)) {
				ps.setInt(1, fileId);
				try (ResultSet rs = ps.executeQuery()) {
					if (rs.next()) {
						String fileName = rs.getString("filename");
						InputStream fileData = rs.getBinaryStream("file_data");
						System.out.println("file data is : " + fileData);
						if (fileData == null) {
							response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found in the database.");
							return;
						}

						// Set response headers for downloading
						response.setContentType("application/octet-stream");
						response.setHeader("Content-Disposition", "attachment; filename=\"" + fileName + "\"");

						try (OutputStream out = response.getOutputStream()) {
							byte[] buffer = new byte[4096];
							int bytesRead;
							while ((bytesRead = fileData.read(buffer)) != -1) {
								out.write(buffer, 0, bytesRead);
							}
							out.flush();
						}

						fileData.close();
					} else {
						response.sendError(HttpServletResponse.SC_NOT_FOUND, "File not found in the database.");
					}
				}
			}
		} catch (SQLException | ClassNotFoundException e) {
			e.printStackTrace();
			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Database error: " + e.getMessage());
		}
	}

	private Connection getConnection() throws SQLException, ClassNotFoundException {
		Class.forName("oracle.jdbc.driver.OracleDriver");
		return DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "elearn", "123");
	}
}
