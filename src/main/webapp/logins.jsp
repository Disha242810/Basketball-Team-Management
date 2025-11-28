<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Login Processing - Basketball Team</title>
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
    }

    .message-container {
      background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
      border-radius: 24px;
      box-shadow: 0 25px 70px rgba(0, 0, 0, 0.6);
      padding: 50px;
      max-width: 500px;
      width: 100%;
      text-align: center;
      border: 1px solid rgba(255, 255, 255, 0.1);
      animation: slideIn 0.6s ease-out;
    }

    @keyframes slideIn {
      from {
        opacity: 0;
        transform: translateY(-40px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .icon {
      font-size: 64px;
      margin-bottom: 20px;
      filter: drop-shadow(0 0 20px rgba(255, 107, 53, 0.5));
    }

    .error-icon {
      font-size: 64px;
      margin-bottom: 20px;
      filter: drop-shadow(0 0 20px rgba(255, 53, 53, 0.5));
    }

    h2 {
      color: #fff;
      font-size: 28px;
      margin-bottom: 15px;
      font-weight: 700;
    }

    p {
      color: #8b92b8;
      font-size: 16px;
      margin-bottom: 30px;
      line-height: 1.6;
    }

    .error-message {
      color: #ff6b6b;
      background: rgba(255, 107, 107, 0.1);
      padding: 15px 20px;
      border-radius: 12px;
      border: 2px solid rgba(255, 107, 107, 0.3);
      margin-bottom: 25px;
      font-weight: 600;
    }

    .back-link {
      display: inline-block;
      background: linear-gradient(135deg, #ff6b35 0%, #f7931e 100%);
      color: #fff;
      text-decoration: none;
      padding: 15px 35px;
      border-radius: 12px;
      font-weight: 700;
      font-size: 16px;
      transition: all 0.3s ease;
      letter-spacing: 0.5px;
      text-transform: uppercase;
      box-shadow: 0 5px 20px rgba(255, 107, 53, 0.35);
    }

    .back-link:hover {
      transform: translateY(-3px);
      box-shadow: 0 10px 30px rgba(255, 107, 53, 0.5);
    }

    .loader {
      border: 4px solid rgba(255, 255, 255, 0.1);
      border-top: 4px solid #ff6b35;
      border-radius: 50%;
      width: 50px;
      height: 50px;
      animation: spin 1s linear infinite;
      margin: 0 auto 20px;
    }

    @keyframes spin {
      0% { transform: rotate(0deg); }
      100% { transform: rotate(360deg); }
    }
  </style>
</head>
<body>

<%
String mob, pass;
mob = request.getParameter("t1");
pass = request.getParameter("t2");

String url = "jdbc:mysql://localhost:3306/aimlb";
String user = "root";
String password = "Divy@nshi2601";

try {
    // Load the MySQL Driver
    Class.forName("com.mysql.cj.jdbc.Driver");

    // Establish Connection
    Connection conn = DriverManager.getConnection(url, user, password);

    // Use PreparedStatement to prevent SQL injection
    String query = "SELECT * FROM student WHERE mobile = ? AND password = ?";
    PreparedStatement pstmt = conn.prepareStatement(query);
    pstmt.setString(1, mob);
    pstmt.setString(2, pass);

    ResultSet rs = pstmt.executeQuery();

    if (rs.next()) {
        // Login successful
        session.setAttribute("smob", mob);
        session.setAttribute("spass", pass);
        session.setAttribute("playerName", rs.getString("name"));

        // Redirect to dashboard
        response.sendRedirect("dashboard.jsp");
    } else {
        // Invalid credentials
%>
        <div class="message-container">
          <div class="error-icon"></div>
          <h2>Login Failed</h2>
          <div class="error-message">
            Invalid mobile number or password!
          </div>
          <p>Please check your credentials and try again.</p>
          <a href="login.jsp" class="back-link">Back to Login</a>
        </div>
<%
    }

    // Close connections
    rs.close();
    pstmt.close();
    conn.close();

} catch (ClassNotFoundException e) {
%>
    <div class="message-container">
      <div class="error-icon"></div>
      <h2>Database Driver Error</h2>
      <div class="error-message">
        MySQL JDBC Driver not found!
      </div>
      <p>Error: <%= e.getMessage() %></p>
      <a href="login.jsp" class="back-link">Back to Login</a>
    </div>
<%
} catch (SQLException e) {
%>
    <div class="message-container">
      <div class="error-icon"></div>
      <h2>Database Connection Error</h2>
      <div class="error-message">
        Unable to connect to database!
      </div>
      <p>Error: <%= e.getMessage() %></p>
      <a href="login.jsp" class="back-link">Back to Login</a>
    </div>
<%
} catch (Exception e) {
%>
    <div class="message-container">
      <div class="error-icon"></div>
      <h2>System Error</h2>
      <div class="error-message">
        An unexpected error occurred!
      </div>
      <p>Error: <%= e.getMessage() %></p>
      <a href="login.jsp" class="back-link">Back to Login</a>
    </div>
<%
}
%>

</body>
</html>