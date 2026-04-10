<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" import="java.util.*" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    String userName = (String) session.getAttribute("userName");

    if (userEmail == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    Map<String, Map<String, String>> users = (Map<String, Map<String, String>>) application.getAttribute("users");
    Map<String, String> user = null;
    if (users != null) {
        user = users.get(userEmail);
    }

    String phone = user != null ? user.get("phone") : "-";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profile | Online Examination System using JSP</title>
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

    <main class="profile-container">
        <section class="profile-card" aria-label="Student information">
            <div class="profile-head">
                <div class="avatar" aria-hidden="true"><%= userName != null && userName.length() >= 2 ? userName.substring(0, 2).toUpperCase() : "ST" %></div>
                <div>
                    <p class="eyebrow">Candidate ID: EXM-2026-1045</p>
                    <h1>Student Profile</h1>
                    <p class="lead">Manage your personal details and exam registration status.</p>
                </div>
            </div>

            <div class="profile-grid">
                <article class="profile-block">
                    <h3>Personal Details</h3>
                    <p><strong>Name:</strong> <%= userName %></p>
                    <p><strong>Email:</strong> <%= userEmail %></p>
                    <p><strong>Phone:</strong> <%= phone %></p>
                </article>

                <article class="profile-block">
                    <h3>Academic Details</h3>
                    <p><strong>Course:</strong> B.Tech</p>
                    <p><strong>Department:</strong> Computer Science</p>
                    <p><strong>Year:</strong> 1st Year</p>
                    <p><strong>College:</strong> National Institute of Technology</p>
                </article>

                <article class="profile-block">
                    <h3>Exam Registration</h3>
                    <p><strong>Status:</strong> Confirmed</p>
                    <p><strong>Exam:</strong> Undergraduate Entrance Test</p>
                    <p><strong>Exam Date:</strong> 25 Apr 2026</p>
                    <p><strong>Center:</strong> Hyderabad Zone 2</p>
                </article>

                <article class="profile-block">
                    <h3>Documents</h3>
                    <p><strong>ID Proof:</strong> Uploaded</p>
                    <p><strong>Photo:</strong> Uploaded</p>
                    <p><strong>Signature:</strong> Uploaded</p>
                    <p><strong>Verification:</strong> Completed</p>
                </article>
            </div>
        </section>
    </main>

</body>
</html>
