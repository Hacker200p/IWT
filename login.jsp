<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="java.lang.ClassNotFoundException" %>
<%@ include file="DBConnection.jsp" %>
<%
    if (session.getAttribute("userEmail") != null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    String error = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || password == null || email.trim().isEmpty() || password.trim().isEmpty()) {
            error = "Please enter email and password.";
        } else {
            try {
                String normalizedEmail = email.trim().toLowerCase();
                Map<String, String> user = getUser(normalizedEmail, password);
                if (user == null) {
                    error = "Invalid email or password.";
                } else {
                    session.setAttribute("userEmail", normalizedEmail);
                    session.setAttribute("userName", user.get("fullName"));
                    response.sendRedirect("dashboard.jsp");
                    return;
                }
            } catch (ClassNotFoundException e) {
                error = "MySQL JDBC driver not found. Add mysql-connector-j.jar to Tomcat lib and restart server.";
            } catch (SQLException e) {
                error = "Database error: " + e.getMessage();
            } catch (Exception e) {
                error = "Database connection error. Please try again.";
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login | Online Examination System using JSP</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

<div class="bg-orb orb-one"></div>
<div class="bg-orb orb-two"></div>

<div class="auth-page">
    <form class="login-card" action="login.jsp" method="post">
        <h2>Student Login</h2>

        <% if (!error.isEmpty()) { %>
            <p class="form-error"><%= error %></p>
        <% } %>

        <label for="login-email">Email ID</label>
        <input id="login-email" name="email" type="email" placeholder="you@example.com" required>

        <label for="login-password">Password</label>
        <input id="login-password" name="password" type="password" placeholder="Enter password" required>

        <button class="login-btn" type="submit">Login</button>

        <div class="links">
            <a href="register.jsp">Register New Account</a>
            <a href="#">Forgot Password?</a>
        </div>

        <p class="demo-hint">Demo login: student@example.com / 12345</p>
    </form>
</div>

</body>
</html>
