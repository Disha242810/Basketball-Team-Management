<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Registration Processing - Basketball Team</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Inter', 'Segoe UI', sans-serif;
      background: #0a0e27;
      min-height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 20px;
      position: relative;
      overflow: hidden;
    }

    body::before {
      content: '';
      position: absolute;
      width: 500px;
      height: 500px;
      background: radial-gradient(circle, rgba(255, 107, 53, 0.15) 0%, transparent 70%);
      border-radius: 50%;
      top: -150px;
      right: -150px;
      animation: pulse 4s ease-in-out infinite;
    }

    @keyframes pulse {
      0%, 100% {
        transform: scale(1);
        opacity: 0.6;
      }
      50% {
        transform: scale(1.2);
        opacity: 1;
      }
    }

    .message-container {
      background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
      border-radius: 24px;
      box-shadow: 0 25px 70px rgba(0, 0, 0, 0.6);
      padding: 50px;
      max-width: 550px;
      width: 100%;
      text-align: center;
      border: 1px solid rgba(255, 255, 255, 0.1);
      animation: slideIn 0.6s ease-out;
      position: relative;
      z-index: 1;
    }

    @keyframes slideIn {
      from {
        opacity: 0;
        transform: translateY(-40px) scale(0.95);
      }
      to {
        opacity: 1;
        transform: translateY(0) scale(1);
      }
    }

    .success-icon {
      font-size: 80px;
      margin-bottom: 25px;
      animation: bounce 1s ease-in-out;
      filter: drop-shadow(0 0 25px rgba(76, 217, 100, 0.6));
    }

    @keyframes bounce {
      0%, 100% {
        transform: scale(1) translateY(0);
      }
      50% {
        transform: scale(1.1) translateY(-10px);
      }
    }

    .error-icon {
      font-size: 80px;
      margin-bottom: 25px;
      animation: shake 0.5s ease-in-out;
      filter: drop-shadow(0 0 25px rgba(255, 107, 107, 0.6));
    }

    @keyframes shake {
      0%, 100% {
        transform: translateX(0);
      }
      25% {
        transform: translateX(-10px);
      }
      75% {
        transform: translateX(10px);
      }
    }

    h2 {
      color: #fff;
      font-size: 32px;
      margin-bottom: 15px;
      font-weight: 800;
      letter-spacing: 0.5px;
    }

    p {
      color: #8b92b8;
      font-size: 16px;
      margin-bottom: 20px;
      line-height: 1.8;
      font-weight: 500;
    }

    .success-message {
      color: #4cd964;
      background: rgba(76, 217, 100, 0.15);
      padding: 18px 25px;
      border-radius: 12px;
      border: 2px solid rgba(76, 217, 100, 0.3);
      margin-bottom: 30px;
      font-weight: 600;
      font-size: 15px;
    }

    .error-message {
      color: #ff6b6b;
      background: rgba(255, 107, 107, 0.15);
      padding: 18px 25px;
      border-radius: 12px;
      border: 2px solid rgba(255, 107, 107, 0.3);
      margin-bottom: 30px;
      font-weight: 600;
      font-size: 15px;
    }

    .user-info {
      background: rgba(255, 255, 255, 0.05);
      padding: 20px;
      border-radius: 12px;
      margin: 25px 0;
      border: 1px solid rgba(255, 255, 255, 0.1);
    }

    .info-item {
      display: flex;
      justify-content: space-between;
      padding: 10px 0;
      border-bottom: 1px solid rgba(255, 255, 255, 0.05);
      font-size: 15px;
    }

    .info-item:last-child {
      border-bottom: none;
    }

    .info-label {
      color: #8b92b8;
      font-weight: 500;
    }

    .info-value {
      color: #fff;
      font-weight: 600;
    }

    .action-link {
      display: inline-block;
      background: linear-gradient(135deg, #ff6b35 0%, #f7931e 100%);
      color: #fff;
      text-decoration: none;
      padding: 16px 40px;
      border-radius: 12px;
      font-weight: 700;
      font-size: 16px;
      transition: all 0.3s ease;
      letter-spacing: 0.5px;
      text-transform: uppercase;
      box-shadow: 0 5px 20px rgba(255, 107, 53, 0.35);
      margin-top: 10px;
    }

    .action-link:hover {
      transform: translateY(-3px);
      box-shadow: 0 10px 30px rgba(255, 107, 53, 0.5);
    }

    .secondary-link {
      display: inline-block;
      color: #ff6b35;
      text-decoration: none;
      font-weight: 600;
      font-size: 15px;
      margin-top: 15px;
      transition: all 0.3s ease;
    }

    .secondary-link:hover {
      color: #f7931e;
      text-decoration: underline;
    }

    .loader {
      border: 5px solid rgba(255, 255, 255, 0.1);
      border-top: 5px solid #ff6b35;
      border-radius: 50%;
      width: 60px;
      height: 60px;
      animation: spin 1s linear infinite;
      margin: 0 auto 25px;
    }

    @keyframes spin {
      0% { transform: rotate(0deg); }
      100% { transform: rotate(360deg); }
    }

    .progress-bar {
      width: 100%;
      height: 4px;
      background: rgba(255, 255, 255, 0.1);
      border-radius: 10px;
      margin-top: 25px;
      overflow: hidden;
    }

    .progress-fill {
      height: 100%;
      background: linear-gradient(90deg, #ff6b35, #f7931e);
      border-radius: 10px;
      animation: progress 3s ease-out forwards;
      box-shadow: 0 0 10px rgba(255, 107, 53, 0.5);
    }

    @keyframes progress {
      from { width: 0%; }
      to { width: 100%; }
    }
  </style>
</head>
<body>

<%
String name, mob, addr, pass, email, position;
name = request.getParameter("t1");
mob = request.getParameter("t2");
addr = request.getParameter("t3");
pass = request.getParameter("t4");
email = request.getParameter("t5");
position = request.getParameter("t6");

String url = "jdbc:mysql://localhost:3306/aimlb";
String user = "root";
String password = "Divy@nshi2601";

try {
    // Load the MySQL Driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Establish Connection
    Connection conn = DriverManager.getConnection(url, user, password);

    // Check if mobile number already exists
    String checkQuery = "SELECT mobile FROM student WHERE mobile = ?";
    PreparedStatement checkStmt = conn.prepareStatement(checkQuery);
    checkStmt.setString(1, mob);
    ResultSet rs = checkStmt.executeQuery();

    if (rs.next()) {
        // Mobile number already exists
        rs.close();
        checkStmt.close();
        conn.close();
%>
        <div class="message-container">
          <div class="error-icon"></div>
          <h2>Registration Failed</h2>
          <div class="error-message">
            This mobile number is already registered!
          </div>
          <p>Please use a different mobile number or try logging in if you already have an account.</p>
          <a href="index.jsp" class="action-link">Try Again</a>
          <br>
          <a href="login.jsp" class="secondary-link">Go to Login →</a>
        </div>
<%
    } else {
        rs.close();
        checkStmt.close();

        // Insert new player - check if email and position columns exist
        String insertQuery = "INSERT INTO student (name, mobile, address, password) VALUES (?, ?, ?, ?)";
        PreparedStatement pstmt = conn.prepareStatement(insertQuery);
        pstmt.setString(1, name);
        pstmt.setString(2, mob);
        pstmt.setString(3, addr);
        pstmt.setString(4, pass);

        int row = pstmt.executeUpdate();
        pstmt.close();
        conn.close();

        if (row > 0) {
            // Registration successful
%>
            <div class="message-container">
              <div class="success-icon"></div>
              <h2>Registration Successful!</h2>
              <div class="success-message">
                Welcome to the Basketball Team, <%= name %>!
              </div>
              <p>Your player account has been created successfully. You can now login and access your dashboard.</p>

              <div class="user-info">
                <div class="info-item">
                  <span class="info-label">Player Name</span>
                  <span class="info-value"><%= name %></span>
                </div>
                <div class="info-item">
                  <span class="info-label">Mobile Number</span>
                  <span class="info-value"><%= mob %></span>
                </div>
                <% if (position != null && !position.isEmpty()) { %>
                <div class="info-item">
                  <span class="info-label">Position</span>
                  <span class="info-value"><%= position %></span>
                </div>
                <% } %>
                <% if (email != null && !email.isEmpty()) { %>
                <div class="info-item">
                  <span class="info-label">Email</span>
                  <span class="info-value"><%= email %></span>
                </div>
                <% } %>
              </div>

              <p>Redirecting to login page in 3 seconds...</p>

              <div class="progress-bar">
                <div class="progress-fill"></div>
              </div>

              <a href="login.jsp" class="action-link" style="margin-top: 25px;">Login Now</a>
            </div>

            <%
            // Auto redirect after 3 seconds
            response.setHeader("Refresh", "3; URL=login.jsp");
            %>
<%
        } else {
            // Registration failed
%>
            <div class="message-container">
              <div class="error-icon"></div>
              <h2>Registration Failed</h2>
              <div class="error-message">
                Unable to register player account!
              </div>
              <p>Please try again or contact support if the problem persists.</p>
              <a href="index.jsp" class="action-link">Try Again</a>
            </div>
<%
        }
    }

} catch (ClassNotFoundException e) {
%>
    <div class="message-container">
      <div class="error-icon"></div>
      <h2>Database Driver Error</h2>
      <div class="error-message">
        MySQL JDBC Driver not found!
      </div>
      <p>Error: <%= e.getMessage() %></p>
      <a href="index.jsp" class="action-link">Back to Registration</a>
    </div>
<%
} catch (SQLException e) {
%>
    <div class="message-container">
      <div class="error-icon"></div>
      <h2>Database Error</h2>
      <div class="error-message">
        Unable to connect to database!
      </div>
      <p>Error: <%= e.getMessage() %></p>
      <a href="index.jsp" class="action-link">Back to Registration</a>
    </div>
<%
} catch (Exception e) {
%>
    <div class="message-container">
      <div class="error-icon">️</div>
      <h2>System Error</h2>
      <div class="error-message">
        An unexpected error occurred!
      </div>
      <p>Error: <%= e.getMessage() %></p>
      <a href="index.jsp" class="action-link">Back to Registration</a>
    </div>
<%
}
%>

</body>
</html>