<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%@ page import="java.sql.SQLException" %>
<%@ page import="java.lang.ClassNotFoundException" %>
<%@ include file="DBConnection.jsp" %>
<%
    String error = "";
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");

        if (fullName == null || email == null || phone == null || password == null || confirmPassword == null
                || fullName.trim().isEmpty() || email.trim().isEmpty() || phone.trim().isEmpty() || password.trim().isEmpty()) {
            error = "Please fill all required fields.";
        } else if (!password.equals(confirmPassword)) {
            error = "Password and Confirm Password do not match.";
        } else {
            try {
                String normalizedEmail = email.trim().toLowerCase();
                if (userExists(normalizedEmail)) {
                    error = "An account with this email already exists.";
                } else if (addUser(fullName.trim(), normalizedEmail, phone.trim(), password)) {
                    session.setAttribute("userEmail", normalizedEmail);
                    session.setAttribute("userName", fullName.trim());
                    response.sendRedirect("dashboard.jsp");
                    return;
                } else {
                    error = "Registration failed. Please try again.";
                }
            } catch (ClassNotFoundException e) {
                error = "MySQL JDBC driver not found. Add mysql-connector-j.jar to Tomcat lib and restart server.";
            } catch (SQLException e) {
                String sqlState = e.getSQLState();
                if ("42000".equals(sqlState) || "42S02".equals(sqlState)) {
                    error = "Database schema is missing. Please run database-schema.sql first.";
                } else if ("28000".equals(sqlState)) {
                    error = "Database credentials are invalid. Check DBConnection.jsp settings.";
                } else if ("23000".equals(sqlState)) {
                    error = "An account with this email already exists.";
                } else {
                    error = "Database error: " + e.getMessage();
                }
            } catch (Exception e) {
                error = "Unexpected error: " + e.getMessage();
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register | Online Examination System using JSP</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

<div class="bg-orb orb-one"></div>
<div class="bg-orb orb-two"></div>

<div class="auth-page">
    <form class="login-card" action="register.jsp" method="post">
        <h2>Create Account Test</h2>

        <% if (!error.isEmpty()) { %>
            <p class="form-error"><%= error %></p>
        <% } %>

        <label for="full-name">Full Name</label>
        <input id="full-name" name="fullName" type="text" placeholder="Your full name" required>

        <label for="email">Email</label>
        <input id="email" name="email" type="email" placeholder="you@example.com" required>

        <label for="phone">Phone Number</label>
        <input id="phone" name="phone" type="text" placeholder="Enter phone number" required>

        <label for="password">Password</label>
        <input id="password" name="password" type="password" placeholder="Create password" required>

        <label for="confirm-password">Confirm Password</label>
        <input id="confirm-password" name="confirmPassword" type="password" placeholder="Re-enter password" required>

        <button class="login-btn" type="submit">Register</button>

        <div class="links">
            <a href="login.jsp">Already have an account? Login</a>
        </div>
    </form>
</div>

</body>
</html>
