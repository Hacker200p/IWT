<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Online Examination System using JSP</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>

    <div class="bg-orb orb-one"></div>
    <div class="bg-orb orb-two"></div>

    <nav class="navbar">
        <div class="logo">Online Examination System</div>
        <div class="nav-buttons">
            <a class="nav-btn" href="profile.html">My Profile</a>
            <button class="nav-btn disabled" disabled>Exams</button>
        </div>
    </nav>

    <div class="container">

        <section class="left" aria-label="Portal information">
            <p class="eyebrow">Online Examination System using JSP</p>
            <h1>Welcome to the Student Exam Dashboard</h1>
            <p class="lead">Register, log in, attempt timed tests, and get instant score analysis with correct and wrong answers.</p>

            <div class="info-grid">
                <article class="info-card">
                    <h3>Rules & Guidelines</h3>
                    <ul>
                        <li>Carry valid ID proof</li>
                        <li>No electronic devices allowed</li>
                        <li>Be on time</li>
                    </ul>
                </article>

                <article class="info-card">
                    <h3>Important Dates</h3>
                    <ul>
                        <li>Registration Start: 1 Jan</li>
                        <li>Last Date: 31 Jan</li>
                    </ul>
                </article>
            </div>

            <p class="announcement">Announcements: Stay updated with latest exam notifications.</p>

            <section class="announcement-board" aria-label="Exam announcements">
                <h3>Exam Announcements</h3>
                <div class="announcement-list">
                    <article class="announcement-item">
                        <p class="announcement-title">Hall Ticket Download Opens</p>
                        <p class="announcement-meta">10 Apr 2026 | Undergraduate Entrance Test</p>
                    </article>

                    <article class="announcement-item">
                        <p class="announcement-title">Center Change Window Active</p>
                        <p class="announcement-meta">12 Apr 2026 | Last date: 15 Apr 2026</p>
                    </article>

                    <article class="announcement-item">
                        <p class="announcement-title">Mock Test Portal Updated</p>
                        <p class="announcement-meta">13 Apr 2026 | New practice set uploaded</p>
                    </article>

                    <article class="announcement-item">
                        <p class="announcement-title">Reporting Time Revised</p>
                        <p class="announcement-meta">14 Apr 2026 | Reach 45 minutes before exam</p>
                    </article>
                </div>
            </section>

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

        <section class="right" aria-label="Login form">
            <form class="login-card" action="#" method="post">
                <h2>Login</h2>

                <label for="login-email">Email ID</label>
                <input id="login-email" type="email" placeholder="you@example.com" required>

                <label for="login-password">Password</label>
                <input id="login-password" type="password" placeholder="Enter password" required>

                <button class="login-btn" type="submit">Login</button>

                <div class="links">
                    <a href="#">Forgot Password?</a>
                    <a href="register.html">Register</a>
                </div>
            </form>
        </section>

    </div>

</body>
</html>
