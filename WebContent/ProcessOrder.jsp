<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.webapp.DBConnection" %>
<%
// Security: Check if user is logged in
String username = (String) session.getAttribute("user");
if (username == null) {
out.print("Please login to place an order.");
return;
}

// Get parameters from the checkout request
String productIdStr = request.getParameter("p_id");
String requestType = "PURCHASE"; // Default type

if (productIdStr != null) {
    try (Connection conn = DBConnection.getConnection()) {
        String sql = "INSERT INTO user_requests (user_name, product_id, request_type, status) VALUES (?, ?, ?, ?)";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setString(1, username);
        ps.setInt(2, Integer.parseInt(productIdStr));
        ps.setString(3, requestType);
        ps.setString(4, "PENDING");
        
        int result = ps.executeUpdate();
        if (result > 0) {
            response.sendRedirect("cart.jsp?status=success");
        }
    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("cart.jsp?status=error");
    }
} else {
    response.sendRedirect("cart.jsp");
}


%>