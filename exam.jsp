<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%@ include file="exam-data.jspf" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Map<String, Object> existingResult = (Map<String, Object>) session.getAttribute("examResult");
    if (existingResult != null && request.getParameter("reset") == null) {
        response.sendRedirect("result.jsp");
        return;
    }

    if (request.getParameter("reset") != null) {
        session.removeAttribute("examStartMillis");
        session.removeAttribute("examResult");
    }

    LinkedHashMap<String, String[]> questions = getExamQuestions();
    LinkedHashMap<String, String> correctAnswers = getCorrectAnswers();

    int totalSeconds = 120;
    Long examStartMillis = (Long) session.getAttribute("examStartMillis");
    if (examStartMillis == null) {
        examStartMillis = System.currentTimeMillis();
        session.setAttribute("examStartMillis", examStartMillis);
    }

    long now = System.currentTimeMillis();
    long elapsedSeconds = (now - examStartMillis) / 1000;
    int remainingSeconds = totalSeconds - (int) elapsedSeconds;

    boolean submitNow = "POST".equalsIgnoreCase(request.getMethod()) || remainingSeconds <= 0;

    if (submitNow) {
        LinkedHashMap<String, String> submittedAnswers = new LinkedHashMap<String, String>();
        int score = 0;

        for (String key : correctAnswers.keySet()) {
            String selected = request.getParameter(key);
            if (selected != null && !selected.trim().isEmpty()) {
                selected = selected.trim();
                submittedAnswers.put(key, selected);
                if (selected.equals(correctAnswers.get(key))) {
                    score++;
                }
            } else {
                submittedAnswers.put(key, null);
            }
        }

        Map<String, Object> result = new HashMap<String, Object>();
        result.put("score", Integer.valueOf(score));
        result.put("total", Integer.valueOf(correctAnswers.size()));
        result.put("submittedAnswers", submittedAnswers);
        result.put("correctAnswers", correctAnswers);
        result.put("autoSubmitted", Boolean.valueOf(remainingSeconds <= 0));
        result.put("submittedAt", new Date());

        session.setAttribute("examResult", result);
        session.removeAttribute("examStartMillis");

        response.sendRedirect("result.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exam | Online Examination System using JSP</title>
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

    <main class="exam-layout">
        <section class="exam-header-card">
            <h1>Online Test</h1>
            <p>Answer all questions before timer ends.</p>
            <div class="timer-box">Time Left: <span id="timer"><%= remainingSeconds %></span> sec</div>
        </section>

        <form id="examForm" class="exam-form" action="exam.jsp" method="post" target="_blank">
            <% int i = 1; %>
            <% for (Map.Entry<String, String[]> entry : questions.entrySet()) {
                String qKey = entry.getKey();
                String[] qData = entry.getValue();
            %>
                <article class="question-card">
                    <h3>Q<%= i %>. <%= qData[0] %></h3>
                    <label><input type="radio" name="<%= qKey %>" value="A"> A. <%= qData[1] %></label>
                    <label><input type="radio" name="<%= qKey %>" value="B"> B. <%= qData[2] %></label>
                    <label><input type="radio" name="<%= qKey %>" value="C"> C. <%= qData[3] %></label>
                    <label><input type="radio" name="<%= qKey %>" value="D"> D. <%= qData[4] %></label>
                </article>
            <% i++; } %>

            <button class="login-btn" type="submit">Submit Exam</button>
        </form>
    </main>

    <script>
        (function () {
            const form = document.getElementById('examForm');
            const timer = document.getElementById('timer');
            const endTime = <%= examStartMillis + (totalSeconds * 1000L) %>;
            let submitted = false;

            function submitExam() {
                if (!submitted) {
                    submitted = true;
                    form.submit();
                }
            }

            function updateTimer() {
                const diff = Math.max(0, Math.floor((endTime - Date.now()) / 1000));
                timer.textContent = diff;
                if (diff <= 0) {
                    submitExam();
                }
            }

            updateTimer();
            setInterval(updateTimer, 1000);
        })();
    </script>

</body>
</html>
