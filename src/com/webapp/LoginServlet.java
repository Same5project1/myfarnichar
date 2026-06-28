package com.webapp;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Get form data
        String email = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            // Get DB connection
            Connection conn = DBConnection.getConnection();

            if (conn == null) {
                throw new Exception("Database not connected");
            }

            // SQL query
            String sql = "SELECT fullname FROM users WHERE email=? AND password=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // ✅ LOGIN SUCCESS

                String name = rs.getString("fullname");

                HttpSession session = request.getSession();
                session.setAttribute("userName", name);
                session.setAttribute("userEmail", email);

                // redirect to home page
                response.sendRedirect("index.jsp");

            } else {
                // ❌ LOGIN FAILED
                response.sendRedirect("login.jsp?error=invalid");
            }

            rs.close();
            ps.close();
            conn.close();

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("login.jsp?error=server");
        }
    }
}