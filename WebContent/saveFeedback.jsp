<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.webapp.DBConnection" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Processing Feedback...</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .msg-box {
            max-width: 500px;
            margin: 100px auto;
            padding: 30px;
            background: #f9f9f9;
            border-radius: 8px;
            text-align: center;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        .success { color: #28a745; }
        .error { color: #dc3545; }
        .back-btn {
            display: inline-block;
            margin-top: 20px;
            padding: 10px 20px;
            background: #333;
            color: #fff;
            text-decoration: none;
            border-radius: 4px;
        }
    </style>
</head>
<body>

<div class="msg-box">
    <%
        // 1. Get parameters from the form
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String ratingStr = request.getParameter("rating");
        String comments = request.getParameter("comments");

        if (name != null && email != null && ratingStr != null) {
            Connection conn = null;
            PreparedStatement ps = null;

            try {
                // 2. Get connection from your DBConnection class
                conn = DBConnection.getConnection();
                
                // 3. Prepare SQL query
                String sql = "INSERT INTO feedback (name, email, rating, comments) VALUES (?, ?, ?, ?)";
                ps = conn.prepareStatement(sql);
                ps.setString(1, name);
                ps.setString(2, email);
                ps.setInt(3, Integer.parseInt(ratingStr));
                ps.setString(4, comments);

                // 4. Execute
                int row = ps.executeUpdate();

                if (row > 0) {
    %>
                    <h2 class="success">Thank You, <%= name %>!</h2>
                    <p>Your feedback has been successfully saved to our database.</p>
                    <p>We appreciate your time in helping us improve Raj Darshan Farnichar.</p>
    <%
                }
            } catch (Exception e) {
                out.println("<h2 class='error'>Error!</h2>");
                out.println("<p>" + e.getMessage() + "</p>");
                e.printStackTrace();
            } finally {
                if (ps != null) ps.close();
                // Note: We don't close the connection here if it's managed by a pool or static reference
            }
        } else {
    %>
            <h2 class="error">Invalid Request</h2>
            <p>Please fill out the feedback form completely.</p>
    <%
        }
    %>
    <a href="index.jsp" class="back-btn">Go Back to Home</a>
</div>

</body>
</html>