<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Feedback - Raj Darshan Farnichar</title>

    <!-- CSS -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/style.css">

    <!-- Time Script -->
    <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.4/moment.min.js"></script>
</head>
<body>

<header>
    <h1>Raj Darshan Farnichar</h1>
    <p>Your gateway to our services</p>

    <div class="datetime-widget">
        <span>📅 Current Date & Time</span>
        <span id="current-time"></span>
    </div>

    <nav>
        <ul>
            <li><a href="index.jsp">🏠 Home</a></li>
            <li><a href="about.jsp">ℹ️ About</a></li>
            <li><a href="services.jsp">🛠️ Services</a></li>
            <li><a href="album.jsp">📸 Album</a></li>
            <li><a href="feedback.jsp">💬 Feedback</a></li>
            <li><a href="login.jsp">🔐 Login</a></li>
            <li><a href="registration.jsp">📝 Registration</a></li>
            <li><a href="logout.jsp">🚪 Logout</a></li>
            <li><a href="cart.jsp">🛒 Cart</a></li>
        </ul>
    </nav>
</header>

<main>
<section id="feedback">
    <h2>Share Your Feedback</h2>

    <!-- Success Message -->
    <%
        String msg = request.getParameter("msg");
        if ("success".equals(msg)) {
    %>
        <p style="color: green;">✅ Feedback submitted successfully!</p>
    <%
        }
    %>

    <form action="saveFeedback.jsp" method="post">

        <label>Name:</label>
        <input type="text" name="name" required>

        <label>Email:</label>
        <input type="email" name="email" required>

        <label>Rating:</label>
        <div>
            <input type="radio" name="rating" value="5"> ⭐⭐⭐⭐⭐
            <input type="radio" name="rating" value="4"> ⭐⭐⭐⭐
            <input type="radio" name="rating" value="3"> ⭐⭐⭐
            <input type="radio" name="rating" value="2"> ⭐⭐
            <input type="radio" name="rating" value="1"> ⭐
        </div>

        <label>Comments:</label>
        <textarea name="comments" rows="5" required></textarea>

        <button type="submit">Submit Feedback</button>
    </form>
</section>
</main>

<footer>
    <p>&copy; 2024 Raj Darshan Farnichar</p>
</footer>

<script>
    // Live Date-Time
    setInterval(() => {
        document.getElementById("current-time").innerHTML =
            new Date().toLocaleString();
    }, 1000);
</script>

</body>
</html>