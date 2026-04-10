<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%@ include file="exam-data.jspf" %>
<%@ include file="DBConnection.jsp" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    String userName = (String) session.getAttribute("userName");

    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Map<String, Object> result = (Map<String, Object>) session.getAttribute("examResult");
    if (result == null) {
        response.sendRedirect("dashboard.jsp");
        return;
    }

    Integer scoreObj = (Integer) result.get("score");
    Integer totalObj = (Integer) result.get("total");
    LinkedHashMap<String, String> submittedAnswers = (LinkedHashMap<String, String>) result.get("submittedAnswers");
    LinkedHashMap<String, String> correctAnswers = (LinkedHashMap<String, String>) result.get("correctAnswers");
    Boolean autoSubmitted = (Boolean) result.get("autoSubmitted");

    int score = scoreObj != null ? scoreObj.intValue() : 0;
    int total = totalObj != null ? totalObj.intValue() : 0;
    int percentage = total > 0 ? (score * 100) / total : 0;

    // Save exam result to database
    try {
        saveExamResult(userEmail, score, total);
    } catch (Exception e) {
        // Log error but don't interrupt the result display
    }

    LinkedHashMap<String, String[]> questions = getExamQuestions();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Result | Online Examination System using JSP</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

    <div class="bg-orb orb-one"></div>
    <div class="bg-orb orb-two"></div>

    <nav class="navbar">
        <div class="logo">Online Examination System</div>
        <div class="nav-buttons">
            <a class="nav-btn" href="dashboard.jsp">Dashboard</a>
            <a class="nav-btn" href="logout.jsp">Logout</a>
        </div>
    </nav>

    <main class="result-layout">
        <section class="result-summary">
            <h1>Exam Result</h1>
            <p class="lead-small">Student: <strong><%= userName %></strong></p>
            <p class="score-pill">Score: <strong><%= score %>/<%= total %></strong> (<%= percentage %>%)</p>
            <% if (Boolean.TRUE.equals(autoSubmitted)) { %>
                <p class="form-error">Exam was auto-submitted because the timer reached zero.</p>
            <% } else { %>
                <p class="form-success">Submitted successfully within the allowed time.</p>
            <% } %>
        </section>

        <section class="result-details">
            <h2>Correct and Wrong Answers</h2>
            <% int index = 1; %>
            <% for (Map.Entry<String, String[]> entry : questions.entrySet()) {
                String qKey = entry.getKey();
                String[] qData = entry.getValue();
                String selected = submittedAnswers.get(qKey);
                String correct = correctAnswers.get(qKey);
                boolean isCorrect = correct != null && correct.equals(selected);
            %>
                <article class="result-card <%= isCorrect ? "correct" : "wrong" %>">
                    <h3>Q<%= index %>. <%= qData[0] %></h3>
                    <p><strong>Your answer:</strong> <%= selected == null ? "Not Answered" : (selected + ". " + answerToText(selected, qData)) %></p>
                    <p><strong>Correct answer:</strong> <%= correct + ". " + answerToText(correct, qData) %></p>
                    <p class="status-text"><%= isCorrect ? "Correct" : "Wrong" %></p>
                </article>
            <% index++; } %>

            <div class="result-actions">
                <a class="login-btn button-link" href="exam.jsp?reset=1">Retake Exam</a>
                <a class="nav-btn button-link muted-link" href="dashboard.jsp">Back to Dashboard</a>
            </div>
        </section>
    </main>

</body>
</html>
