<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%!
    // Database connection configuration
    private static final String DB_DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String DB_URL = "jdbc:mysql://localhost:3306/exam_system";
    private static final String DB_USERNAME = "root";
    private static final String DB_PASSWORD = "";

    // Get database connection
    public static Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName(DB_DRIVER);
        return DriverManager.getConnection(DB_URL, DB_USERNAME, DB_PASSWORD);
    }

    // Execute SELECT query
    public static ResultSet executeQuery(String query) throws ClassNotFoundException, SQLException {
        Connection conn = getConnection();
        Statement stmt = conn.createStatement();
        return stmt.executeQuery(query);
    }

    // Execute INSERT, UPDATE, DELETE query
    public static int executeUpdate(String query) throws ClassNotFoundException, SQLException {
        Connection conn = null;
        Statement stmt = null;
        try {
            conn = getConnection();
            stmt = conn.createStatement();
            return stmt.executeUpdate(query);
        } finally {
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
    }

    // Check if user exists
    public static boolean userExists(String email) throws ClassNotFoundException, SQLException {
        String query = "SELECT id FROM users WHERE email = '" + email.replace("'", "''") + "'";
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            conn = getConnection();
            stmt = conn.createStatement();
            rs = stmt.executeQuery(query);
            return rs.next();
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
    }

    // Get user by email and password
    public static java.util.Map<String, String> getUser(String email, String password) throws ClassNotFoundException, SQLException {
        String query = "SELECT id, full_name, email, phone FROM users WHERE email = '" + email.replace("'", "''") + "' AND password = '" + password.replace("'", "''") + "'";
        Connection conn = null;
        Statement stmt = null;
        ResultSet rs = null;
        try {
            conn = getConnection();
            stmt = conn.createStatement();
            rs = stmt.executeQuery(query);
            if (rs.next()) {
                java.util.Map<String, String> user = new java.util.HashMap<String, String>();
                user.put("id", rs.getString("id"));
                user.put("fullName", rs.getString("full_name"));
                user.put("email", rs.getString("email"));
                user.put("phone", rs.getString("phone"));
                return user;
            }
            return null;
        } finally {
            if (rs != null) rs.close();
            if (stmt != null) stmt.close();
            if (conn != null) conn.close();
        }
    }

    // Add new user
    public static boolean addUser(String fullName, String email, String phone, String password) throws ClassNotFoundException, SQLException {
        String query = "INSERT INTO users (full_name, email, phone, password) VALUES ('" + 
                       fullName.replace("'", "''") + "', '" + 
                       email.replace("'", "''") + "', '" + 
                       phone.replace("'", "''") + "', '" + 
                       password.replace("'", "''") + "')";
        try {
            executeUpdate(query);
            return true;
        } catch (SQLException e) {
            return false;
        }
    }

    // Save exam result
    public static boolean saveExamResult(String userEmail, int score, int totalQuestions) throws ClassNotFoundException, SQLException {
        double percentage = (double) score / totalQuestions * 100;
        String query = "INSERT INTO exam_results (user_email, score, total_questions, percentage) VALUES ('" + 
                       userEmail.replace("'", "''") + "', " + score + ", " + totalQuestions + ", " + percentage + ")";
        try {
            executeUpdate(query);
            return true;
        } catch (SQLException e) {
            return false;
        }
    }
%>
