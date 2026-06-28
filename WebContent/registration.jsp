<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<main style="max-width: 500px; margin: 50px auto; padding: 20px;">
    <section id="registration" class="glass-morphism" style="background: white; padding: 30px; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.1);">
        <h2 style="text-align: center; color: var(--secondary-color); margin-bottom: 20px;">Create Account</h2>
        
        <% if ("failed".equals(request.getParameter("error"))) { %>
            <div class="error-msg">Registration failed. Please try again.</div>
        <% } %>

        <form action="RegisterServlet" method="post">
            <label for="fullname">Full Name</label>
            <input type="text" id="fullname" name="fullname" placeholder="Enter your full name" required 
                   style="width: 100%; padding: 12px; margin: 8px 0 20px; border: 1px solid #ddd; border-radius: 6px;">
            
            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" placeholder="example@mail.com" required
                   style="width: 100%; padding: 12px; margin: 8px 0 20px; border: 1px solid #ddd; border-radius: 6px;">
            
            <label for="regpassword">Password</label>
            <input type="password" id="regpassword" name="regpassword" placeholder="Create a strong password" required
                   style="width: 100%; padding: 12px; margin: 8px 0 20px; border: 1px solid #ddd; border-radius: 6px;">
            
            <button type="submit" class="btn-primary" style="width: 100%; background: #8d6e63; color: white; padding: 12px; border: none; border-radius: 6px; cursor: pointer;">Register Now</button>
        </form>
        
        <div style="margin-top: 20px; text-align: center;">
            Already have an account? <a href="login.jsp" style="color: #8d6e63; font-weight: 600;">Login here</a>
        </div>
    </section>
</main>

<footer>
    <p>&copy; 2024 Raj Darshan Farnichar. All rights reserved.</p>
</footer>
