# MySQL Database Setup Instructions

## Prerequisites
- MySQL Server installed and running
- MySQL JDBC Driver (mysql-connector-java-x.x.x.jar)

## Setup Steps

### 1. Install MySQL JDBC Driver
- Download MySQL Connector/J from: https://dev.mysql.com/downloads/connector/j/
- Extract the JAR file
- Copy `mysql-connector-java-x.x.x.jar` to your Tomcat `lib` folder:
  - **Tomcat path**: `CATALINA_HOME/lib/`
  - Example: `C:\Program Files\Apache Tomcat 9.0\lib\`

### 2. Create Database and Tables
- Open MySQL command line or MySQL Workbench
- Run the SQL script:
  ```bash
  mysql -u root -p < database-schema.sql
  ```
  Or paste the contents of `database-schema.sql` directly in MySQL client

### 3. Configure Database Connection
- Open `DBConnection.jsp`
- Update the connection parameters if needed:
  ```jsp
  private static final String DB_URL = "jdbc:mysql://localhost:3306/exam_system";
  private static final String DB_USERNAME = "root";
  private static final String DB_PASSWORD = "";
  ```

### 4. Redeploy Application
- Restart your Tomcat server for the JDBC driver to be loaded
- Redeploy the application

## Database Configuration

### File: `db-config.properties`
Contains database connection settings:
- `db.driver` - JDBC Driver class
- `db.url` - Database URL
- `db.username` - Database user
- `db.password` - Database password

### File: `DBConnection.jsp`
Provides utility methods:
- `getConnection()` - Get database connection
- `executeQuery(query)` - Execute SELECT query
- `executeUpdate(query)` - Execute INSERT/UPDATE/DELETE
- `userExists(email)` - Check if user exists
- `getUser(email, password)` - Get user details
- `addUser()` - Register new user
- `saveExamResult()` - Save exam results

## Usage in JSP Files

To use database functions in your JSP files:

```jsp
<%@ include file="DBConnection.jsp" %>
<%
    // Use functions like:
    if (!userExists(email)) {
        addUser(fullName, email, phone, password);
    }
%>
```

## Test Connection
- Login with sample credentials:
  - Email: `student@example.com`
  - Password: `12345`

## Notes
- Currently using basic string concatenation for queries (vulnerable to SQL injection)
- For production, update `DBConnection.jsp` to use PreparedStatements
- Keep database credentials secure - use environment variables in production
