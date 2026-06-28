<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String userName = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>About Us - Raj Darshan Farnichar</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.4/moment.min.js"></script>
</head>
<body>

    <header>
        <h1>Raj Darshan Farnichar</h1>
        <p>Premium Woodcraft & Interior Solutions</p>
        <div class="datetime-widget" id="datetime-display">
            <span class="time-display" id="current-time">Loading...</span>
        </div>
    </header>

    <nav>
        <ul>	
            <li><a href="index.jsp">🏠 Home</a></li>
            <li><a href="about.jsp" class="active">ℹ️ About</a></li>
            <li><a href="services.jsp">🛠️ Services</a></li>
            <li><a href="album.jsp">📸 Album</a></li>
            <% if (userName != null) { %>
                <li style="color: var(--accent-color); font-weight: 600;">👤 <%= userName %></li>
                <li><a href="logout.jsp">🚪 Logout</a></li>
            <% } else { %>
                <li><a href="login.jsp">🔐 Login</a></li>
                <li><a href="registration.jsp">📝 Registration</a></li>
            <% } %>
            <li><a href="cart.jsp">🛒 Cart</a></li>
        </ul>
    </nav>

    <main>
        <section id="about" class="glass-card">
            <h2>About Raj Darshan Farnichar</h2>
            <p>Welcome to <strong>Raj Darshan Farnichar</strong>, a trusted name in high-quality wooden furniture since 2010. Located in Bhayandar (East), Mumbai, we specialize in blending traditional craftsmanship with modern functionality.</p>
            <div class="image-container">
                <img src="https://images.unsplash.com/photo-1540518614846-7eded433c457?auto=format&fit=crop&w=1200&q=80" alt="Furniture Design">
            </div>
            <button id="read-more-btn" class="btn-primary" style="margin-top: 25px; max-width: 200px;">Read More</button>
            <div id="extra-info" style="display: none; margin-top: 20px; padding: 15px; background: #fdf2f2; border-radius: 8px; color: var(--secondary-color);">
                <p>Visit our showroom for a free 3D interior design consultation!</p>
            </div>
        </section>
    </main>

    <footer>
        <p>&copy; 2024 Raj Darshan Farnichar | Shop No. 5, Bhayandar East, Mumbai.</p>
    </footer>

    <script>
        function updateTime() {
            document.getElementById('current-time').textContent = moment().format('MMMM Do YYYY, h:mm:ss a');
        }
        setInterval(updateTime, 1000);
        updateTime();

        const btn = document.getElementById('read-more-btn');
        const extra = document.getElementById('extra-info');
        btn.addEventListener('click', () => {
            const isHidden = extra.style.display === 'none';
            extra.style.display = isHidden ? 'block' : 'none';
            btn.textContent = isHidden ? 'Read Less' : 'Read More';
        });
    </script>
</body>
</html>