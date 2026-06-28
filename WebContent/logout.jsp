<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Log out logic: Invalidate the session
    if (session != null) {
        session.invalidate();
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Logout - Raj Darshan Farnichar</title>
    <link rel="stylesheet" href="css/style.css">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/moment.js/2.29.4/moment.min.js"></script>
</head>
<body>
    <header>
        <h1>Raj Darshan Farnichar</h1>
        <p>Your gateway to our services</p>
        <div class="datetime-widget" id="datetime-display">
            <span class="date-label">📅 Current Date & Time</span>
            <span class="time-display" id="current-time">Loading...</span>
        </div>
        <nav>
            <ul>
                <li><a href="index.jsp">🏠 Home</a></li>
                <li><a href="login.jsp">🔐 Login</a></li>
                <li><a href="registration.html">📝 Registration</a></li>
            </ul>
        </nav>
    </header>
    <main>
        <section id="logout" style="text-align: center; padding: 50px;">
            <h2>Successfully Logged Out</h2>
            <p>Thank you for visiting Raj Darshan Farnichar. Your session has been safely closed.</p>
            <br>
            <a href="index.jsp" class="btn-primary" style="text-decoration: none; padding: 10px 20px;">Return to Home</a>
        </section>
    </main>
    <footer>
        <p>&copy; 2024 Raj Darshan Farnichar. All rights reserved.</p>
    </footer>
    <script>
        function updateTime() {
            const now = moment().format('MMMM Do YYYY, h:mm:ss a');
            document.getElementById('current-time').textContent = now;
        }
        setInterval(updateTime, 1000);
        updateTime();
    </script>
</body>
</html>