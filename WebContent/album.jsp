<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
    String userName = (String) session.getAttribute("userName");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Product Album | Raj Darshan Farnichar</title>
    <link rel="stylesheet" href="css/style.css">

    <style>
        .album-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
            gap: 25px;
            padding: 20px 0;
        }

        .product-card {
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            transition: 0.3s;
        }

        .product-card:hover {
            transform: translateY(-5px);
        }

        .product-img {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .product-details {
            padding: 15px;
        }

        .price {
            color: #f39c12;
            font-weight: bold;
            font-size: 1.2rem;
        }

        .btn-primary {
            background-color: #4e342e;
            color: white;
            padding: 10px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
        }

        .btn-primary:hover {
            background-color: #8d6e63;
        }
    </style>
</head>

<body>

<header>
    <h1>Raj Darshan Farnichar</h1>
    <p>Our Product Gallery</p>

    <nav>
        <ul id="nav-menu">
            <li><a href="index.jsp">🏠 Home</a></li>
            <li><a href="album.jsp">📸 Album</a></li>

            <% if (userName != null) { %>
                <li><span style="color: #f39c12;">Welcome, <%= userName %></span></li>
                <li><a href="LogoutServlet">🚪 Logout</a></li>
            <% } else { %>
                <li><a href="login.jsp">🔐 Login</a></li>
            <% } %>

            <li><a href="cart.jsp">🛒 Cart</a></li>
        </ul>
    </nav>
</header>

<main>
    <div class="album-container">

        <%
            String url = "jdbc:mysql://localhost:3306/javaproject1";
            String dbUser = "root";
            String dbPass = "";

            Connection conn = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null;

            try {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(url, dbUser, dbPass);

                String query = "SELECT * FROM products";
                pstmt = conn.prepareStatement(query);
                rs = pstmt.executeQuery();

                while (rs.next()) {
        %>

        <div class="product-card">
            <img src="<%= rs.getString("p_image_url") %>" 
                 class="product-img" 
                 onerror="this.src='https://via.placeholder.com/300x200?text=No+Image'">

            <div class="product-details">
                <small><%= rs.getString("p_category") %></small>
                <h3><%= rs.getString("p_name") %></h3>
                <p><%= rs.getString("p_description") %></p>
                <p class="price">₹<%= rs.getDouble("p_price") %></p>

                <!-- ✅ ADD TO CART BUTTON -->
                <button class="btn-primary"
                    onclick="addToCart(
                        '<%= rs.getString("p_name") %>',
                        <%= rs.getDouble("p_price") %>
                    )">
                    Add to Cart 🛒
                </button>
            </div>
        </div>

        <%
                }
            } catch (Exception e) {
                out.println("<p>Error: " + e.getMessage() + "</p>");
            } finally {
                try { if (rs != null) rs.close(); } catch(Exception e) {}
                try { if (pstmt != null) pstmt.close(); } catch(Exception e) {}
                try { if (conn != null) conn.close(); } catch(Exception e) {}
            }
        %>

    </div>
</main>

<footer>
    <p>&copy; 2024 Raj Darshan Farnichar</p>
</footer>

<!-- ✅ JavaScript for Cart -->
<script>
function addToCart(name, price) {

    let cart = JSON.parse(localStorage.getItem("cart")) || [];

    let existingItem = cart.find(item => item.name === name);

    if (existingItem) {
        existingItem.qty = (existingItem.qty || 1) + 1;
    } else {
        cart.push({
            name: name,
            price: price,
            qty: 1
        });
    }

    localStorage.setItem("cart", JSON.stringify(cart));

    alert(name + " added to cart!");
}
</script>

</body>
</html>