<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");

    // Static Admin Credentials - You can also fetch these from your 'javaproject1' database
    if ("admin".equals(user) && "admin123".equals(pass)) {
        session.setAttribute("adminUser", user);
        response.sendRedirect("admin_dashboard.jsp");
    } else {
        response.sendRedirect("login.jsp?error=1");
    }
%>