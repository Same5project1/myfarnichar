<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Orders - Raj Darshan Admin</title>
    <link rel="stylesheet" type="text/css" href="css/styleadmin.css">
     <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/styleadmin.css">
 
    <style>
        /* Status styling based on your DB columns */
        .badge {
            padding: 5px 10px;
            border-radius: 4px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        .pending { background: #fff3cd; color: #856404; }
        .confirmed { background: #d4edda; color: #155724; }
        
        .order-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background: white;
        }
        .order-table th, .order-table td {
            border: 1px solid #ddd;
            padding: 12px;
            text-align: left;
        }
        .order-table th { background-color: #f4f4f4; }
        
        .btn-action {
            padding: 6px 12px;
            text-decoration: none;
            color: white;
            border-radius: 4px;
            font-size: 0.8rem;
        }
        .btn-confirm { background-color: #27ae60; }
    </style>
</head>
<body>

 <div class="sidebar">
        <h2>RAJ DARSHAN</h2>
        <ul>
            <li><a href="admin_dashboard.jsp" class="active">Dashboard</a></li>
            <li><a href="manage_products.jsp">Manage Inventory</a></li>
            <li><a href="view_orders.jsp">Customer Orders</a></li>
            <li><a href="logout.jsp" style="margin-top: 50px; color: #e74c3c;">Log Out</a></li>
        </ul>
    </div>

    <div class="sidebar">
        <h2>RAJ DARSHAN</h2>
        <ul>
            <li><a href="admin_dashboard.jsp">Dashboard</a></li>
            <li><a href="manage_products.jsp">Manage Inventory</a></li>
            <li><a href="view_orders.jsp" class="active">Customer Orders</a></li>
            <li><a href="logout.jsp" style="margin-top: 50px; color: #e74c3c;">Log Out</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="header">
            <h1>Customer Orders</h1>
            <div class="user-info">Pending & Confirmed Requests</div>
        </div>

        <table class="order-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Customer Name</th>
                    <th>Product</th>
                    <th>Qty</th>
                    <th>Total Price</th>
                    <th>Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    try {
                        // DB connection details based on your screenshot
                        Class.forName("com.mysql.cj.jdbc.Driver");
                        Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/javaproject1", "root", "");
                        
                        String query = "SELECT * FROM orders ORDER BY o_id DESC";
                        Statement stmt = conn.createStatement();
                        ResultSet rs = stmt.executeQuery(query);
                        
                        while(rs.next()) {
                            String currentStatus = rs.getString("status");
                            String badgeClass = currentStatus.equalsIgnoreCase("Pending") ? "pending" : "confirmed";
                %>
                <tr>
                    <td>#<%= rs.getInt("o_id") %></td>
                    <td><%= rs.getString("user_name") %></td>
                    <td><%= rs.getString("product_name") %></td>
                    <td><%= rs.getInt("quantity") %></td>
                    <td>₹<%= rs.getDouble("total_price") %></td>
                    <td><span class="badge <%= badgeClass %>"><%= currentStatus %></span></td>
                    <td>
                        <% if(currentStatus.equalsIgnoreCase("Pending")) { %>
                            <a href="update_status.jsp?id=<%= rs.getInt("o_id") %>&status=Confirmed" 
                               class="btn-action btn-confirm">Confirm Order</a>
                        <% } else { %>
                            <span style="color: #888;">Complete</span>
                        <% } %>
                    </td>
                </tr>
                <%
                        }
                        conn.close();
                    } catch (Exception e) {
                        out.println("Error: " + e.getMessage());
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>