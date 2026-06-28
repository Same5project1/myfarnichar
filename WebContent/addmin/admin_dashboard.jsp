<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.webapp.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Raj Darshan - Admin Dashboard</title>
    <!-- Linking to the CSS file in your WebContent/css folder -->
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/styleadmin.css">
</head>
<body>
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

    <!-- Main Content Panel -->
    <div class="main-content">
        <div class="header">
            <h1>Analytics Overview</h1>
            <div class="user-info">Welcome, Admin</div>
        </div>

        <%
            // Variables to hold database values
            int totalProducts = 0;
            int pendingOrders = 0;
            double totalRevenue = 0;

            Connection conn = null;
            Statement st = null;
            ResultSet rs = null;

            try {
                conn = DBConnection.getConnection();
                st = conn.createStatement();
                
                // 1. Fetch Total Product Count
                rs = st.executeQuery("SELECT COUNT(*) FROM products");
                if(rs.next()) totalProducts = rs.getInt(1);
                rs.close();
                
                // 2. Fetch Pending Order Count (User requests in cart/processing)
                rs = st.executeQuery("SELECT COUNT(*) FROM orders WHERE status='Pending'");
                if(rs.next()) pendingOrders = rs.getInt(1);
                rs.close();
                
                // 3. Calculate Total Sales Revenue (Sum of Completed orders)
                rs = st.executeQuery("SELECT SUM(total_price) FROM orders WHERE status='Completed'");
                if(rs.next()) totalRevenue = rs.getDouble(1);
                rs.close();
                
            } catch (Exception e) {
                // Log the error to the server console if database connection fails
                e.printStackTrace();
            } finally {
                // Ensuring connections are closed to prevent memory leaks
                if(st != null) st.close();
                if(conn != null) conn.close();
            }
        %>

        <!-- Top Statistical Cards -->
        <div class="stats-grid">
            <div class="stat-card">
                <span>Total Furniture Items</span>
                <h3><%= totalProducts %></h3>
            </div>
            <div class="stat-card">
                <span>New Requests (Pending)</span>
                <h3 style="color: var(--warning);"><%= pendingOrders %></h3>
            </div>
            <div class="stat-card">
                <span>Total Sales Revenue</span>
                <h3 style="color: var(--success);">₹<%= String.format("%.2f", totalRevenue) %></h3>
            </div>
        </div>

        <!-- Recent Activity Table -->
        <div class="table-container">
            <h3>Recent Customer Activity</h3>
            <table>
                <thead>
                    <tr>
                        <th>Order ID</th>
                        <th>Customer</th>
                        <th>Product</th>
                        <th>Amount</th>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        try {
                            conn = DBConnection.getConnection();
                            st = conn.createStatement();
                            // Fetching the 5 most recent orders
                            rs = st.executeQuery("SELECT * FROM orders ORDER BY order_date DESC LIMIT 5");
                            
                            while(rs.next()) {
                    %>
                    <tr>
                        <td>#<%= rs.getInt("id") %></td>
                        <td><%= rs.getString("user_name") %></td>
                        <td><%= rs.getString("product_name") %></td>
                        <td>₹<%= rs.getDouble("total_price") %></td>
                        <td>
                            <span class="status-badge <%= rs.getString("status").toLowerCase() %>">
                                <%= rs.getString("status") %>
                            </span>
                        </td>
                    </tr>
                    <% 
                            }
                        } catch (Exception e) {
                            out.println("<tr><td colspan='5'>Error loading data.</td></tr>");
                        } finally {
                            if(rs != null) rs.close();
                            if(st != null) st.close();
                            if(conn != null) conn.close();
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
</body>
</html>