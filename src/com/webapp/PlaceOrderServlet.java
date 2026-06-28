package com.webapp;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 * PlaceOrderServlet handles the final checkout process for Raj Darshan Farnichar.
 * It receives customer details and the shopping cart JSON from cart.jsp.
 */
@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        String userName = (String) session.getAttribute("userName");

        // Basic check: User must be logged in to place an order
        if (userName == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Retrieve form data from the cart.jsp checkout form
        String customerName = request.getParameter("customer_name");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String cartJson = request.getParameter("cart_json");
        String totalAmountStr = request.getParameter("total_amount");

        double totalAmount = 0;
        try {
            if (totalAmountStr != null) {
                totalAmount = Double.parseDouble(totalAmountStr);
            }
        } catch (NumberFormatException e) {
            totalAmount = 0;
        }

        Connection conn = null;
        PreparedStatement psOrder = null;
        PreparedStatement psItems = null;

        try {
            conn = DBConnection.getConnection();
            // Start transaction to ensure data integrity
            conn.setAutoCommit(false);

            // 1. Insert into orders table (Master table)
            // SQL includes customer details and the total payable amount
            String sqlOrder = "INSERT INTO orders (user_name, customer_display_name, address, phone, total_price, status, order_date) VALUES (?, ?, ?, ?, ?, 'PENDING', CURRENT_TIMESTAMP)";
            psOrder = conn.prepareStatement(sqlOrder, Statement.RETURN_GENERATED_KEYS);
            psOrder.setString(1, userName);
            psOrder.setString(2, customerName);
            psOrder.setString(3, address);
            psOrder.setString(4, phone);
            psOrder.setDouble(5, totalAmount);
            
            int affectedRows = psOrder.executeUpdate();

            if (affectedRows == 0) {
                throw new SQLException("Creating order failed, no rows affected.");
            }

            // Retrieve the generated unique ID for this order
            int orderId = 0;
            try (ResultSet generatedKeys = psOrder.getGeneratedKeys()) {
                if (generatedKeys.next()) {
                    orderId = generatedKeys.getInt(1);
                } else {
                    throw new SQLException("Creating order failed, no ID obtained.");
                }
            }

            // 2. Log the purchase request in the user_requests table
            // This maintains compatibility with the existing view_orders.jsp dashboard
            String sqlItems = "INSERT INTO user_requests (user_name, product_details, status, request_date) VALUES (?, ?, 'PENDING', CURRENT_TIMESTAMP)";
            psItems = conn.prepareStatement(sqlItems);
            
            // Storing the JSON-formatted cart details for reference
            psItems.setString(1, userName);
            psItems.setString(2, "Order #" + orderId + " | Items: " + cartJson);
            psItems.executeUpdate();

            // Commit the transaction after both inserts succeed
            conn.commit();

            /**
             * Redirect to a success page.
             * Note: In order_success.jsp, add a script to clear local storage:
             * <script>localStorage.removeItem('cart');</script>
             */
            response.sendRedirect("order_success.jsp?id=" + orderId);

        } catch (Exception e) {
            // Roll back changes if any part of the database operation fails
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=server");
        } finally {
            // Clean up resources
            try { if (psOrder != null) psOrder.close(); } catch (SQLException e) {}
            try { if (psItems != null) psItems.close(); } catch (SQLException e) {}
            try { if (conn != null) conn.close(); } catch (SQLException e) {}
        }
    }
}