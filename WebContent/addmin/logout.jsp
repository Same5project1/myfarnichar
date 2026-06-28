<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Invalidate the current session to log out the admin
    session.removeAttribute("adminUser");
    session.invalidate();
    
    // Redirect back to the login page
    response.sendRedirect("login.jsp");
%>