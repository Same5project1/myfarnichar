<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.webapp.DBConnection" %>
 
    <link rel="stylesheet" type="text/css" href="<%= request.getContextPath() %>/css/styleadmin.css">
 
 <div class="sidebar">
        <h2>RAJ DARSHAN</h2>
        <ul>
            <li><a href="admin_dashboard.jsp" class="active">Dashboard</a></li>
            <li><a href="manage_products.jsp">Manage Inventory</a></li>
            <li><a href="view_orders.jsp">Customer Orders</a></li>
            <li><a href="logout.jsp" style="margin-top: 50px; color: #e74c3c;">Log Out</a></li>
        </ul>
    </div>
<div class="main-content">
    <div class="header">
        <h1>Product Management</h1>
        <div class="user-info">Admin / Inventory</div>
    </div>

    <!-- Dynamic Success/Error Feedback Messages -->
    <% 
        String successMsg = request.getParameter("success");
        String errorMsg = request.getParameter("error");
        
        if(successMsg != null) { 
            String displayMsg = "Action completed successfully!";
            if(successMsg.equals("added")) displayMsg = "New product saved successfully!";
            if(successMsg.equals("updated")) displayMsg = "Product updated successfully!";
            if(successMsg.equals("deleted")) displayMsg = "Product deleted successfully!";
    %>
        <div style="background: #d4edda; color: #155724; padding: 15px; border-radius: 8px; margin-bottom: 20px; border: 1px solid #c3e6cb; font-weight: 600;">
            ✓ <%= displayMsg %>
        </div>
    <% } %>
    
    <% if(errorMsg != null) { %>
        <div style="background: #f8d7da; color: #721c24; padding: 15px; border-radius: 8px; margin-bottom: 20px; border: 1px solid #f5c6cb; font-weight: 600;">
            ⚠ Error: <%= errorMsg %>
        </div>
    <% } %>

    <div class="form-container">
        <h3>Add New Furniture Item</h3>
        <form action="<%= request.getContextPath() %>/ProductServlet" method="post" enctype="multipart/form-data">
            <div class="form-grid" style="display: grid; grid-template-columns: 2fr 1fr; gap: 30px;">
                <div>
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 15px;">
                        <div>
                            <label>Product Name</label>
                            <input type="text" name="p_name" placeholder="e.g. Modern Sofa" required style="width:100%; padding:10px; margin-top:5px;">
                        </div>
                        <div>
                            <label>Category</label>
                            <select name="p_category" style="width:100%; padding:10px; margin-top:5px;">
                                <option value="Living Room">Living Room</option>
                                <option value="Bedroom">Bedroom</option>
                                <option value="Office">Office</option>
                                <option value="Kitchen">Kitchen</option>
                                <option value="Dining">Dining</option>
                            </select>
                        </div>
                    </div>
                    
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 20px; margin-bottom: 15px;">
                        <div>
                            <label>Price (₹)</label>
                            <input type="number" step="0.01" name="p_price" placeholder="0.00" required style="width:100%; padding:10px; margin-top:5px;">
                        </div>
                        <div>
                            <label>Product Image</label>
                            <input type="file" name="p_image_file" id="p_image_file" accept="image/*" onchange="previewImage(this)" required style="width:100%; padding:8px; margin-top:5px;">
                        </div>
                    </div>
                    
                    <label>Description</label>
                    <textarea name="p_description" rows="3" placeholder="Enter item details..." style="width:100%; padding:10px; margin-top:5px; resize: none;"></textarea>
                </div>

                <div style="text-align: center; background: #f9f9f9; padding: 15px; border-radius: 8px; border: 1px dashed #ccc;">
                    <label style="display: block; margin-bottom: 10px; font-weight: 600;">Image Preview</label>
                    <div id="previewContainer" style="width: 100%; height: 180px; display: flex; align-items: center; justify-content: center; overflow: hidden; background: white; border: 1px solid #eee;">
                        <img src="https://via.placeholder.com/150?text=No+Image" id="imgPreview" alt="Preview" style="max-width: 100%; max-height: 100%; object-fit: contain;">
                    </div>
                </div>
            </div>
            
            <button type="submit" class="btn btn-primary" style="margin-top: 20px; padding: 12px 25px; cursor: pointer;">Save Product</button>
        </form>
    </div>

    <div class="table-container">
        <h3>Current Inventory</h3>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Preview</th>
                    <th>Name</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    Connection conn = null;
                    Statement st = null;
                    ResultSet rs = null;
                    try {
                        conn = DBConnection.getConnection();
                        st = conn.createStatement();
                        rs = st.executeQuery("SELECT * FROM products ORDER BY p_id DESC");
                        while(rs.next()) {
                            String imgUrl = rs.getString("p_image_url");
                            if(imgUrl == null || imgUrl.isEmpty()) imgUrl = "images/products/default.jpg";
                %>
                <tr>
                    <td>#<%= rs.getInt("p_id") %></td>
                    <td>
                        <img src="<%= request.getContextPath() %>/<%= imgUrl %>" 
                             onerror="this.src='https://via.placeholder.com/50?text=N/A'"
                             style="width: 50px; height: 40px; object-fit: cover; border-radius: 4px;">
                    </td>
                    <td><strong><%= rs.getString("p_name") %></strong></td>
                    <td><%= rs.getString("p_category") %></td>
                    <td>₹<%= String.format("%.2f", rs.getDouble("p_price")) %></td>
                    <td>
                        <a href="edit_product.jsp?id=<%= rs.getInt("p_id") %>" style="color: var(--accent); text-decoration: none; margin-right: 15px; font-weight: 600;">Edit</a>
                        <a href="<%= request.getContextPath() %>/ProductServlet?action=delete&id=<%= rs.getInt("p_id") %>" 
                           style="color: var(--danger); text-decoration: none; font-weight: 600;" 
                           onclick="return confirm('Permanently delete this item?')">Delete</a>
                    </td>
                </tr>
                <% 
                        }
                    } catch (Exception e) {
                        out.println("<tr><td colspan='6' style='color:red;'>Error loading inventory: " + e.getMessage() + "</td></tr>");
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
