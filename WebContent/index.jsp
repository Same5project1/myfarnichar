<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
// Session management: check if user is logged in
String userName = (String) session.getAttribute("userName");
%>

<header>
 <link rel="stylesheet" href="css/style.css">
   
    <h1>Raj Darshan Farnichar</h1>
    <p>Crafting Elegance for Your Home & Office</p>
    
    <div id="datetime-display">
        <span>📅</span>
        <span id="current-time">Loading...</span>
    </div>

    <nav>
        <div id="hamburger">
            <span></span>
            <span></span>
            <span></span>
        </div>
      
        <ul id="nav-menu">
            <li><a href="index.jsp">🏠 Home</a></li>
            <li><a href="about.jsp">ℹ️ About</a></li>
            <li><a href="services.jsp">🛠️ Services</a></li>
            <li><a href="album.jsp">📸 Album</a></li>
            <li><a href="feedback.jsp">💬 Feedback</a></li>
            
            <% if (userName != null) { %>
                <li><span style="color: #f39c12; font-weight: bold;">Welcome, <%= userName %></span></li>
                <li><a href="LogoutServlet">🚪 Logout</a></li>
            <% } else { %>
                <li><a href="login.jsp">🔐 Login</a></li>
                <li><a href="registration.jsp">📝 Registration</a></li>
            <% } %>
            
            <li><a href="cart.jsp">🛒 Cart</a></li>
        </ul>
    </nav>
</header>

<main>
    <section id="hero" class="glass-morphism">
        <h2>Welcome to Premium Woodcraft</h2>
        <p>We provide high-quality modular kitchens, wardrobes, and office furniture tailored to your needs.</p>
        <button class="btn-primary" onclick="window.location.href='album.jsp'">Explore Gallery</button>
    </section>

    <section id="contact" style="display:none; padding: 40px; background: white; border-radius: 15px; margin-top: 20px;">
        <h2>Contact Us</h2>
        <p>📍 Shop No. 5, Near Station, Bhayandar East, Mumbai</p>
        <p>📞 +91 98765 43210</p>
        <button class="btn-primary" onclick="showSection('hero')">Back to Home</button>
    </section>
</main>

<div id="alert-box" style="display:none; position: fixed; bottom: 20px; right: 20px; background: #4e342e; color: white; padding: 15px; border-radius: 8px; z-index: 1000;"></div>

<footer>
    <p>&copy; 2024 Raj Darshan Farnichar. All rights reserved.</p>
</footer>

<script>
    function updateDateTime() {
        const currentTimeEl = document.getElementById('current-time');
        if (window.moment) {
            const now = moment();
            currentTimeEl.textContent = now.format('dddd, MMMM Do YYYY - HH:mm:ss');
        }
    }
    setInterval(updateDateTime, 1000);
    updateDateTime();

    function showSection(sectionId) {
        document.querySelectorAll('main section').forEach(sec => {
            sec.style.display = 'none';
        });
        const target = document.getElementById(sectionId);
        if (target) {
            target.style.display = 'block';
            window.scrollTo({ top: 0 });
        }
    }

    const hamburger = document.getElementById('hamburger');
    const navMenu = document.getElementById('nav-menu');
    hamburger.addEventListener('click', () => {
        navMenu.style.display = (navMenu.style.display === 'block') ? 'none' : 'block';
    });
</script>
