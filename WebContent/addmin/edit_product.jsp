<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.webapp.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Edit Product - Raj Darshan</title>
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/styleadmin.css">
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
            <li><a href="manage_products.jsp" class="active">Manage Inventory</a></li>
            <li><a href="view_orders.jsp">Customer Orders</a></li>
            <li><a href="logout.jsp" style="margin-top: 50px; color: #e74c3c;">Log Out</a></li>
        </ul>
    </div>

    <div class="main-content">
        <div class="header">
            <h1>Edit Product</h1>
            <div class="user-info">Modify Furniture Details</div>
        </div>

        <%
            String id = request.getParameter("id");
            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;
            try {
                conn = DBConnection.getConnection();
                pstmt = conn.prepareStatement("SELECT * FROM products WHERE p_id = ?");
                pstmt.setInt(1, Integer.parseInt(id));
                rs = pstmt.executeQuery();
                if(rs.next()) {
        %>

        <div class="form-container">
            <form action="<%= request.getContextPath() %>/ProductServlet" method="post" enctype="multipart/form-data">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="p_id" value="<%= rs.getInt("p_id") %>">
                <input type="hidden" name="existing_image" value="<%= rs.getString("p_image_url") %>">

                <div class="form-grid" style="display: grid; grid-template-columns: 2fr 1fr; gap: 30px;">
                    <div>
                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 15px;">
                            <div>
                                <label>Product Name</label>
                                <input type="text" name="p_name" value="<%= rs.getString("p_name") %>" required style="width:100%; padding:10px;">
                            </div>
                            <div>
                                <label>Category</label>
                                <select name="p_category" style="width:100%; padding:10px;">
                                    <option value="Living Room" <%= rs.getString("p_category").equals("Living Room") ? "selected" : "" %>>Living Room</option>
                                    <option value="Bedroom" <%= rs.getString("p_category").equals("Bedroom") ? "selected" : "" %>>Bedroom</option>
                                    <option value="Office" <%= rs.getString("p_category").equals("Office") ? "selected" : "" %>>Office</option>
                                    <option value="Kitchen" <%= rs.getString("p_category").equals("Kitchen") ? "selected" : "" %>>Kitchen</option>
                                </select>
                            </div>
                        </div>
                        
                        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 15px;">
                            <div>
                                <label>Price (₹)</label>
                                <input type="number" step="0.01" name="p_price" value="<%= rs.getDouble("p_price") %>" required style="width:100%; padding:10px;">
                            </div>
                            <div>
                                <label>Change Image (Optional)</label>
                                <input type="file" name="p_image_file" accept="image/*" onchange="previewImage(this)" style="width:100%; padding:8px;">
                            </div>
                        </div>
                        
                        <label>Description</label>
                        <textarea name="p_description" rows="4" style="width:100%; padding:10px; resize: none;"><%= rs.getString("p_description") %></textarea>
                    </div>

                    <div style="text-align: center; background: #f9f9f9; padding: 15px; border-radius: 8px; border: 1px dashed #ccc;">
                        <label style="display: block; margin-bottom: 10px; font-weight: 600;">Current / New Preview</label>
                        <div style="width: 100%; height: 200px; display: flex; align-items: center; justify-content: center; background: white; border: 1px solid #eee;">
                            <img src="<%= request.getContextPath() %>/<%= rs.getString("p_image_url") %>" id="imgPreview" style="max-width: 100%; max-height: 100%; object-fit: contain;">
                        </div>
                    </div>
                </div>
                
                <div style="margin-top: 20px;">
                    <button type="submit" class="btn btn-primary" style="padding: 12px 25px;">Update Product</button>
                    <a href="manage_products.jsp" style="margin-left: 15px; color: #666; text-decoration: none;">Cancel</a>
                </div>
            </form>
        </div>

        <% 
                } else {
                    out.println("<p>Product not found.</p>");
                }
            } catch (Exception e) {
                out.println("<p>Error: " + e.getMessage() + "</p>");
            } finally {
                if(rs != null) rs.close();
                if(pstmt != null) pstmt.close();
                if(conn != null) conn.close();
            }
        %>
    </div>

    <script>
        function previewImage(input) {
            const imgPreview = document.getElementById('imgPreview');
            if (input.files && input.files[0]) {
                const reader = new FileReader();
                reader.onload = function(e) { imgPreview.src = e.target.result; };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
</body>
</html>