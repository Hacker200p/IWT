<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    String userName = (String) session.getAttribute("userName");

    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    if (request.getParameter("retake") != null) {
        session.removeAttribute("examStartMillis");
        session.removeAttribute("examResult");
    }

    Map<String, Object> examResult = (Map<String, Object>) session.getAttribute("examResult");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard | Online Examination System using JSP</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

    <div class="bg-orb orb-one"></div>
    <div class="bg-orb orb-two"></div>

    <nav class="navbar">
        <div class="logo">Online Examination System</div>
        <div class="nav-buttons">
            <a class="nav-btn" href="profile.jsp">My Profile</a>
            <a class="nav-btn" href="logout.jsp">Logout</a>
        </div>
    </nav>

    <div class="container">

        <section class="left" aria-label="Portal information">
            <p class="eyebrow">Online Examination System using JSP</p>
            <h1>Welcome, <%= userName %></h1>
            <p class="lead">Access your dashboard, attempt timed exams, and receive instant answer-wise feedback.</p>

            <div class="info-grid">
                <article class="info-card">
                    <h3>Timed Examination</h3>
                    <ul>
                        <li>Timer starts automatically</li>
                        <li>Auto submission on timeout</li>
                        <li>One click to begin test</li>
                    </ul>
                </article>

                <article class="info-card">
                    <h3>Result Evaluation</h3>
                    <ul>
                        <li>Instant score generation</li>
                        <li>Correct and wrong answers</li>
                        <li>Question-wise review</li>
                    </ul>
                </article>
            </div>

            <section class="feature-board" aria-label="System features">
                <h3>Core Features</h3>
                <ul class="feature-list">
                    <li>User registration and login system</li>
                    <li>Dashboard interface after login</li>
                    <li>Timed examination system</li>
                    <li>Automatic submission on timeout</li>
                    <li>Instant result evaluation</li>
                    <li>Display of correct and wrong answers</li>
                </ul>
            </section>
        </section>

        <section class="right" aria-label="Exam control">
            <div class="login-card exam-panel">
                <h2>Exam Dashboard</h2>
                <p class="lead-small">Duration: 2 minutes | Questions: 5</p>

                <% if (examResult != null) { %>
                    <p class="form-success">
                        Last score: <strong><%= examResult.get("score") %>/<%= examResult.get("total") %></strong>
                    </p>
                    <a class="login-btn button-link" href="result.jsp">View Last Result</a>
                    <a class="nav-btn button-link muted-link" href="dashboard.jsp?retake=1">Reset and Retake Exam</a>
                <% } else { %>
                    <a class="login-btn button-link" href="exam.jsp">Start Exam</a>
                <% } %>
            </div>
        </section>

    </div>

</body>
</html>
