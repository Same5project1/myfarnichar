<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.webapp.DBConnection" %>
<%
if (session.getAttribute("adminUser") == null) {
response.sendRedirect("login.jsp");
return;
}
%>

<div class="main-content">
    <h1>Customer Purchase Requests</h1>
    
    <div class="table-container">
        <table border="1" style="width: 100%; border-collapse: collapse; margin-top: 20px;">
            <thead>
                <tr style="background: #2c3e50; color: white;">
                    <th style="padding: 12px;">Req ID</th>
                    <th style="padding: 12px;">Customer Name</th>
                    <th style="padding: 12px;">Product Details</th>
                    <th style="padding: 12px;">Date</th>
                    <th style="padding: 12px;">Status</th>
                    <th style="padding: 12px;">Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    try (Connection conn = DBConnection.getConnection()) {
                        // Joining user_requests with products to show names
                        String sql = "SELECT r.*, p.p_name, p.p_price FROM user_requests r " +
                                     "LEFT JOIN products p ON r.product_id = p.p_id " +
                                     "ORDER BY r.request_date DESC";
                        Statement st = conn.createStatement();
                        ResultSet rs = st.executeQuery(sql);
                        
                        while(rs.next()) {
                %>
                <tr>
                    <td style="padding: 10px; text-align: center;">#<%= rs.getInt("req_id") %></td>
                    <td style="padding: 10px;"><%= rs.getString("user_name") %></td>
                    <td style="padding: 10px;">
                        <strong><%= rs.getString("p_name") != null ? rs.getString("p_name") : "N/A" %></strong><br>
                        <small>Price: ₹<%= rs.getDouble("p_price") %></small>
                    </td>
                    <td style="padding: 10px;"><%= rs.getTimestamp("request_date") %></td>
                    <td style="padding: 10px; text-align: center;">
                        <span class="status-badge <%= rs.getString("status").equals("PENDING") ? "status-pending" : "status-completed" %>">
                            <%= rs.getString("status") %>
                        </span>
                    </td>
                    <td style="padding: 10px; text-align: center;">
                        <% if(rs.getString("status").equals("PENDING")) { %>
                            <a href="updateStatus.jsp?id=<%= rs.getInt("req_id") %>&status=COMPLETED" 
                               style="color: #27ae60; font-weight: bold; text-decoration: none;">Mark Completed</a>
                        <% } else { %>
                            <span style="color: #95a5a6;">Processed</span>
                        <% } %>
                    </td>
                </tr>
                <%      }
                    } catch (Exception e) { out.print("Error: " + e.getMessage()); }
                %>
            </tbody>
        </table>
    </div>
</div>
