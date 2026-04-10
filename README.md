# Online Examination System using JSP

This project is a web-based examination system developed using JSP, HTML, and CSS. It allows students to register, log in, access a dashboard, and attempt timed online tests. The system automatically starts a timer when the test begins and submits the test when time expires. After submission, it evaluates the answers and displays correct and incorrect responses along with the final score.

## Features

- User registration and login system
- Dashboard interface after login
- Timed examination system
- Automatic submission on timeout
- Instant result evaluation
- Display of correct and wrong answers

The system ensures a simple, efficient, and user-friendly interface for conducting online exams.

## JSP Pages Added

- `index.jsp` -> redirects to login
- `login.jsp` -> student login
- `register.jsp` -> student registration
- `dashboard.jsp` -> post-login dashboard
- `profile.jsp` -> student profile view
- `exam.jsp` -> timed exam page with auto submit
- `result.jsp` -> score and answer-wise evaluation
- `logout.jsp` -> session logout
- `exam-data.jspf` -> shared question and answer data

## Quick Start

1. Deploy this folder in a JSP container (for example Apache Tomcat).
2. Open `index.jsp`.
3. Register a new account, or use demo credentials:
	- Email: `student@example.com`
	- Password: `12345`
