package com.webapp;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("regpassword");

        Connection conn = null;
        PreparedStatement ps = null;

        try {
            // ✅ Get Connection
            conn = DBConnection.getConnection();

            if (conn == null) {
                throw new Exception("Database connection failed!");
            }

            // ✅ Insert Query
            String sql = "INSERT INTO users (fullname, email, password) VALUES (?, ?, ?)";
            ps = conn.prepareStatement(sql);

            ps.setString(1, fullname);
            ps.setString(2, email);
            ps.setString(3, password);

            int result = ps.executeUpdate();

            if (result > 0) {
                // ✅ SUCCESS
                response.sendRedirect("login.jsp?msg=success");
            } else {
                // ❌ FAILED
                response.sendRedirect("registration.jsp?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("registration.jsp?error=exception");
        } finally {
            // ✅ Close resources (IMPORTANT)
            try {
                if (ps != null) ps.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
    }
}