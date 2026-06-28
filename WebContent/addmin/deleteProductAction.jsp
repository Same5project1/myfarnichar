<%@ page import="java.sql.*, com.webapp.DBConnection" %>
   <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/styleadmin.css">
   <!-- Navigation Sidebar -->
    <div class="sidebar">
        <h2>RAJ DARSHAN</h2>
        <ul>
            <li><a href="admin_dashboard.jsp" class="active">Dashboard</a></li>
            <li><a href="manage_products.jsp">Manage Inventory</a></li>
            <li><a href="view_orders.jsp">Customer Orders</a></li>
            <li><a href="logout.jsp" style="margin-top: 50px; color: #e74c3c;">Log Out</a></li>
        </ul>
    </div>
<%
    String id = request.getParameter("id");
    try (Connection conn = DBConnection.getConnection()) {
        PreparedStatement ps = conn.prepareStatement("DELETE FROM products WHERE id = ?");
        ps.setInt(1, Integer.parseInt(id));
        ps.executeUpdate();
        response.sendRedirect("manage_products.jsp?msg=deleted");
    } catch (Exception e) {
        out.println(e.getMessage());
    }
%>