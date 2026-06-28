<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<main style="max-width: 400px; margin: 80px auto;">
    <div class="login-box" style="background: white; padding: 30px; border-radius: 12px; box-shadow: 0 10px 25px rgba(0,0,0,0.1);">
        <h2 style="text-align: center; margin-bottom: 20px; color: #4e342e;">User Login</h2>

        <%-- Success Message from Registration --%>
        <% if ("success".equals(request.getParameter("msg"))) { %>
            <div class="msg-box success">Registration successful! Please login.</div>
        <% } %>

        <%-- Error Messages from LoginServlet --%>
        <% if ("invalid".equals(request.getParameter("error"))) { %>
            <div class="msg-box error">Invalid Email or Password.</div>
        <% } else if ("server".equals(request.getParameter("error"))) { %>
            <div class="msg-box error">Server error. Please try again later.</div>
        <% } %>

        <form action="LoginServlet" method="post">
            <label>Email Address</label>
            <input type="email" name="username" placeholder="Enter your email" required
                   style="width: 100%; padding: 12px; margin: 8px 0 15px; border: 1px solid #ccc; border-radius: 6px;">
            
            <label>Password</label>
            <input type="password" name="password" placeholder="Enter password" required
                   style="width: 100%; padding: 12px; margin: 8px 0 20px; border: 1px solid #ccc; border-radius: 6px;">

            <button type="submit" style="width: 100%; padding: 12px; background: #8d6e63; color: white; border: none; border-radius: 6px; cursor: pointer; font-weight: 600;">Login</button>
        </form>

        <div style="margin-top: 20px; text-align: center; font-size: 0.9rem;">
            Don't have an account? <a href="registration.jsp" style="color: #8d6e63; font-weight: 600;">Register here</a>
        </div>
    </div>
</main>

<footer>
    <p>&copy; 2024 Raj Darshan Farnichar. All rights reserved.</p>
</footer>
