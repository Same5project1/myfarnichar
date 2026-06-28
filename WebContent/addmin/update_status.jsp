<%@ page import="java.sql.*" %>
<%
    String orderId = request.getParameter("id");
    String newStatus = request.getParameter("status");

    if (orderId != null && newStatus != null) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/javaproject1", "root", "");
            
            PreparedStatement pstmt = conn.prepareStatement("UPDATE orders SET status = ? WHERE o_id = ?");
            pstmt.setString(1, newStatus);
            pstmt.setInt(2, Integer.parseInt(orderId));
            
            pstmt.executeUpdate();
            conn.close();
            
            // Redirect back to the orders view
            response.sendRedirect("view_orders.jsp");
        } catch (Exception e) {
            out.println("Update failed: " + e.getMessage());
        }
    }
%>