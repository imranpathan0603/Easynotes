package com.easynotes.display;

import java.io.IOException;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/ProfileServlet")
public class ProfileServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("login.html");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        String username = null, collegeName = null;
        List<String> pdfList = new ArrayList<>();

        try {
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:XE", "elearn", "123");

            // Fetch user details
            String userQuery = "SELECT name, college FROM usersregister WHERE id = ?";
            PreparedStatement psUser = con.prepareStatement(userQuery);
            psUser.setInt(1, userId);
            ResultSet rsUser = psUser.executeQuery();

            if (rsUser.next()) {
                username = rsUser.getString("name");
                collegeName = rsUser.getString("college");
            }

            // Fetch PDFs uploaded by user
            String pdfQuery = "SELECT topic  FROM uploadfiles WHERE uploader=?";
            PreparedStatement psPdf = con.prepareStatement(pdfQuery);
            psPdf.setInt(1, userId);
            ResultSet rsPdf = psPdf.executeQuery();

            while (rsPdf.next()) {
                pdfList.add(rsPdf.getString("topic"));
            }

            // Set attributes for JSP
            request.setAttribute("username", username);
            request.setAttribute("collegeName", collegeName);
            request.setAttribute("pdfList", pdfList);

            con.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
       

        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}
