<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Player Profile - Basketball Team</title>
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
  color: #fff;
}

.container {
  display: flex;
  min-height: 100vh;
}

/* Sidebar Styles */
.sidebar {
  width: 280px;
  background: linear-gradient(180deg, #141b3d 0%, #0f1528 100%);
  padding: 30px 20px;
  box-shadow: 4px 0 30px rgba(255, 107, 53, 0.1);
  position: fixed;
  height: 100vh;
  overflow-y: auto;
  border-right: 1px solid rgba(255, 255, 255, 0.05);
}

.sidebar-header {
  text-align: center;
  margin-bottom: 40px;
  padding-bottom: 25px;
  border-bottom: 1px solid rgba(255, 255, 255, 0.1);
}

.logo {
  font-size: 48px;
  margin-bottom: 10px;
  filter: drop-shadow(0 0 20px rgba(255, 107, 53, 0.5));
}

.sidebar h2 {
  color: #fff;
  font-size: 22px;
  margin-bottom: 5px;
  font-weight: 700;
  letter-spacing: 0.5px;
}

.sidebar .subtitle {
  color: #8b92b8;
  font-size: 12px;
  text-transform: uppercase;
  letter-spacing: 1px;
  font-weight: 500;
}

.nav {
  list-style: none;
}

.nav li {
  margin: 8px 0;
}

.nav a {
  display: flex;
  align-items: center;
  gap: 15px;
  padding: 16px 20px;
  color: #8b92b8;
  text-decoration: none;
  transition: all 0.3s ease;
  font-size: 15px;
  border-radius: 12px;
  font-weight: 500;
  position: relative;
  overflow: hidden;
}

.nav a::before {
  content: '';
  position: absolute;
  left: 0;
  top: 0;
  height: 100%;
  width: 3px;
  background: linear-gradient(180deg, #ff6b35, #f7931e);
  transform: scaleY(0);
  transition: transform 0.3s ease;
}

.nav a:hover,
.nav a.active {
  background: rgba(255, 107, 53, 0.1);
  color: #ff6b35;
  transform: translateX(5px);
}

.nav a:hover::before,
.nav a.active::before {
  transform: scaleY(1);
}

.nav-icon {
  font-size: 20px;
  width: 24px;
  text-align: center;
}

/* Main Content */
.main-content {
  flex: 1;
  margin-left: 280px;
  padding: 40px;
  background: #0a0e27;
}

/* Profile Header */
.profile-header {
  background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
  padding: 40px;
  border-radius: 20px;
  margin-bottom: 35px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.4);
  border: 1px solid rgba(255, 255, 255, 0.05);
  display: flex;
  align-items: center;
  gap: 40px;
  position: relative;
  overflow: hidden;
}

.profile-header::before {
  content: '';
  position: absolute;
  top: 0;
  right: 0;
  width: 300px;
  height: 300px;
  background: radial-gradient(circle, rgba(255, 107, 53, 0.15) 0%, transparent 70%);
  border-radius: 50%;
  transform: translate(30%, -30%);
}

.profile-avatar {
  width: 150px;
  height: 150px;
  border-radius: 50%;
  background: linear-gradient(135deg, #ff6b35, #f7931e);
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 64px;
  box-shadow: 0 10px 30px rgba(255, 107, 53, 0.4);
  position: relative;
  z-index: 1;
  flex-shrink: 0;
}

.profile-info {
  flex: 1;
  position: relative;
  z-index: 1;
}

.profile-name {
  font-size: 36px;
  font-weight: 800;
  color: #fff;
  margin-bottom: 10px;
}

.profile-position {
  font-size: 18px;
  color: #ff6b35;
  margin-bottom: 20px;
  font-weight: 600;
}

.profile-stats {
  display: flex;
  gap: 30px;
  flex-wrap: wrap;
}

.stat-box {
  background: rgba(255, 255, 255, 0.05);
  padding: 15px 25px;
  border-radius: 12px;
  border: 1px solid rgba(255, 255, 255, 0.1);
}

.stat-label {
  font-size: 13px;
  color: #8b92b8;
  margin-bottom: 5px;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.stat-value {
  font-size: 24px;
  font-weight: 700;
  color: #fff;
}

/* Info Cards Grid */
.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
  gap: 25px;
  margin-bottom: 35px;
}

.info-card {
  background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
  padding: 35px;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
  border: 1px solid rgba(255, 255, 255, 0.05);
  transition: all 0.3s ease;
}

.info-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 50px rgba(255, 107, 53, 0.15);
}

.card-title {
  font-size: 20px;
  font-weight: 700;
  color: #fff;
  margin-bottom: 25px;
  display: flex;
  align-items: center;
  gap: 12px;
}

.card-icon {
  font-size: 24px;
  color: #ff6b35;
}

.info-item {
  display: flex;
  justify-content: space-between;
  padding: 15px 0;
  border-bottom: 1px solid rgba(255, 255, 255, 0.05);
  align-items: center;
}

.info-item:last-child {
  border-bottom: none;
  padding-bottom: 0;
}

.info-label {
  color: #8b92b8;
  font-weight: 500;
  font-size: 15px;
}

.info-value {
  color: #fff;
  font-weight: 600;
  font-size: 15px;
  text-align: right;
}

/* Edit Button */
.edit-btn {
  background: linear-gradient(135deg, #ff6b35 0%, #f7931e 100%);
  color: #fff;
  border: none;
  padding: 14px 30px;
  border-radius: 12px;
  font-size: 16px;
  font-weight: 700;
  cursor: pointer;
  transition: all 0.3s ease;
  letter-spacing: 0.5px;
  text-transform: uppercase;
  box-shadow: 0 5px 20px rgba(255, 107, 53, 0.35);
  display: inline-flex;
  align-items: center;
  gap: 10px;
}

.edit-btn:hover {
  transform: translateY(-3px);
  box-shadow: 0 10px 30px rgba(255, 107, 53, 0.5);
}

/* Achievement Badges */
.badges-section {
  background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
  padding: 35px;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
  border: 1px solid rgba(255, 255, 255, 0.05);
  margin-bottom: 35px;
}

.badges-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
  gap: 20px;
  margin-top: 20px;
}

.badge {
  background: rgba(255, 255, 255, 0.05);
  padding: 25px;
  border-radius: 12px;
  text-align: center;
  border: 1px solid rgba(255, 255, 255, 0.1);
  transition: all 0.3s ease;
}

.badge:hover {
  background: rgba(255, 107, 53, 0.1);
  border-color: rgba(255, 107, 53, 0.3);
  transform: translateY(-5px);
}

.badge-icon {
  font-size: 48px;
  margin-bottom: 10px;
  filter: drop-shadow(0 0 10px rgba(255, 107, 53, 0.3));
}

.badge-name {
  font-size: 14px;
  color: #8b92b8;
  font-weight: 600;
}

/* Responsive */
@media (max-width: 768px) {
  .sidebar {
    width: 80px;
    padding: 20px 10px;
  }

  .sidebar-header .logo {
    font-size: 32px;
  }

  .sidebar h2,
  .sidebar .subtitle,
  .nav span {
    display: none;
  }

  .nav a {
    justify-content: center;
    padding: 14px;
  }

  .main-content {
    margin-left: 80px;
    padding: 20px;
  }

  .profile-header {
    flex-direction: column;
    text-align: center;
  }

  .profile-stats {
    justify-content: center;
  }

  .info-grid {
    grid-template-columns: 1fr;
  }
}

/* Scrollbar Styling */
::-webkit-scrollbar {
  width: 8px;
}

::-webkit-scrollbar-track {
  background: #0a0e27;
}

::-webkit-scrollbar-thumb {
  background: linear-gradient(180deg, #ff6b35, #f7931e);
  border-radius: 10px;
}

::-webkit-scrollbar-thumb:hover {
  background: #ff6b35;
}
</style>
</head>
<body>

<div class="container">

  <!-- Sidebar -->
  <aside class="sidebar">
    <div class="sidebar-header">
      <div class="logo"></div>
      <h2>Basketball Pro</h2>
      <p class="subtitle">Player Hub</p>
    </div>
    <ul class="nav">
      <li>
        <a href="dashboard.jsp">
          <span class="nav-icon"></span>
          <span>Dashboard</span>
        </a>
      </li>
      <li>
        <a href="profile.jsp" class="active">
          <span class="nav-icon"></span>
          <span>Profile</span>
        </a>
      </li>
      <li>
        <a href="performance.jsp">
          <span class="nav-icon"></span>
          <span>Performance</span>
        </a>
      </li>
      <li>
        <a href="schedule.jsp">
          <span class="nav-icon"></span>
          <span>Schedule</span>
        </a>
      </li>
      <li>
        <a href="matches.jsp">
          <span class="nav-icon"></span>
          <span>Games</span>
        </a>
      </li>
      <li>
        <a href="messages.jsp">
          <span class="nav-icon"></span>
          <span>Messages</span>
        </a>
      </li>
      <li>
        <a href="logout.jsp">
          <span class="nav-icon"></span>
          <span>Logout</span>
        </a>
      </li>
    </ul>
  </aside>

  <!-- Main Content -->
  <main class="main-content">

    <%
      String mob, pass, playerName = "", playerEmail = "", playerPosition = "", playerAddress = "";
      int playerAge = 0, jerseyNumber = 23;
      double height = 0.0, weight = 0.0;

      mob = (String) session.getAttribute("smob");
      pass = (String) session.getAttribute("spass");

      String url = "jdbc:mysql://localhost:3306/aimlb";
      String user = "root";
      String password = "Divy@nshi2601";

      try {
          Class.forName("com.mysql.cj.jdbc.Driver");
          Connection conn = DriverManager.getConnection(url, user, password);

          PreparedStatement pstmt = conn.prepareStatement("SELECT * FROM student WHERE mobile=?");
          pstmt.setString(1, mob);
          ResultSet rs = pstmt.executeQuery();

          if(rs.next()) {
              playerName = rs.getString("name");
              playerEmail = rs.getString("email") != null ? rs.getString("email") : "Not provided";
              playerAddress = rs.getString("address");

              // Default values if columns don't exist
              playerPosition = "Point Guard";
              playerAge = 24;
              height = 6.2;
              weight = 190.0;
          }

          rs.close();
          pstmt.close();
          conn.close();
      } catch (Exception e) {
          out.println("<p style='color:#ff6b35;'>Error: " + e.getMessage() + "</p>");
      }
    %>

    <!-- Profile Header -->
    <section class="profile-header">
      <div class="profile-avatar">

      </div>
      <div class="profile-info">
        <h1 class="profile-name"><%= playerName %></h1>
        <p class="profile-position"> <%= playerPosition %>  Jersey #<%= jerseyNumber %></p>
        <div class="profile-stats">
          <div class="stat-box">
            <div class="stat-label">Games Played</div>
            <div class="stat-value">18</div>
          </div>
          <div class="stat-box">
            <div class="stat-label">Total Points</div>
            <div class="stat-value">245</div>
          </div>
          <div class="stat-box">
            <div class="stat-label">Avg Points</div>
            <div class="stat-value">13.6</div>
          </div>
          <div class="stat-box">
            <div class="stat-label">Player Rating</div>
            <div class="stat-value">8.7</div>
          </div>
        </div>
      </div>
    </section>

    <!-- Info Grid -->
    <div class="info-grid">
      <!-- Personal Information -->
      <div class="info-card">
        <h2 class="card-title">
          <span class="card-icon"></span>
          Personal Information
        </h2>
        <div class="info-item">
          <span class="info-label">Full Name</span>
          <span class="info-value"><%= playerName %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Age</span>
          <span class="info-value"><%= playerAge %> years</span>
        </div>
        <div class="info-item">
          <span class="info-label">Height</span>
          <span class="info-value"><%= height %> ft</span>
        </div>
        <div class="info-item">
          <span class="info-label">Weight</span>
          <span class="info-value"><%= weight %> lbs</span>
        </div>
        <div class="info-item">
          <span class="info-label">Position</span>
          <span class="info-value"><%= playerPosition %></span>
        </div>
      </div>

      <!-- Contact Information -->
      <div class="info-card">
        <h2 class="card-title">
          <span class="card-icon"></span>
          Contact Information
        </h2>
        <div class="info-item">
          <span class="info-label">Mobile Number</span>
          <span class="info-value"><%= mob %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Email</span>
          <span class="info-value"><%= playerEmail %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Address</span>
          <span class="info-value"><%= playerAddress %></span>
        </div>
        <div style="margin-top: 20px;">
          <button class="edit-btn" onclick="alert('Edit profile feature coming soon!')">
            <span></span>
            Edit Profile
          </button>
        </div>
      </div>
    </div>

    <!-- Achievement Badges -->
    <section class="badges-section">
      <h2 class="card-title">
        <span class="card-icon"></span>
        Achievements & Badges
      </h2>
      <div class="badges-grid">
        <div class="badge">
          <div class="badge-icon"></div>
          <div class="badge-name">MVP Player</div>
        </div>
        <div class="badge">
          <div class="badge-icon"></div>
          <div class="badge-name">Hot Streak</div>
        </div>
        <div class="badge">
          <div class="badge-icon"></div>
          <div class="badge-name">Sharp Shooter</div>
        </div>
        <div class="badge">
          <div class="badge-icon"></div>
          <div class="badge-name">All Star</div>
        </div>
        <div class="badge">
          <div class="badge-icon"></div>
          <div class="badge-name">Team Captain</div>
        </div>
        <div class="badge">
          <div class="badge-icon"></div>
          <div class="badge-name">Champion</div>
        </div>
      </div>
    </section>

    <!-- Additional Stats -->
    <div class="info-grid">
      <div class="info-card">
        <h2 class="card-title">
          <span class="card-icon"></span>
          Career Statistics
        </h2>
        <div class="info-item">
          <span class="info-label">Total Games</span>
          <span class="info-value">18</span>
        </div>
        <div class="info-item">
          <span class="info-label">Total Points</span>
          <span class="info-value">245</span>
        </div>
        <div class="info-item">
          <span class="info-label">Total Assists</span>
          <span class="info-value">89</span>
        </div>
        <div class="info-item">
          <span class="info-label">Rebounds</span>
          <span class="info-value">67</span>
        </div>
        <div class="info-item">
          <span class="info-label">Field Goal %</span>
          <span class="info-value">45.8%</span>
        </div>
      </div>

      <div class="info-card">
        <h2 class="card-title">
          <span class="card-icon"></span>
          Season Highlights
        </h2>
        <div class="info-item">
          <span class="info-label">Best Game</span>
          <span class="info-value">32 Points</span>
        </div>
        <div class="info-item">
          <span class="info-label">Most Assists</span>
          <span class="info-value">12 in one game</span>
        </div>
        <div class="info-item">
          <span class="info-label">Winning Streak</span>
          <span class="info-value">8 games</span>
        </div>
        <div class="info-item">
          <span class="info-label">Current Form</span>
          <span class="info-value"> Excellent</span>
        </div>
        <div class="info-item">
          <span class="info-label">Team Ranking</span>
          <span class="info-value">2nd Place</span>
        </div>
      </div>
    </div>

  </main>
</div>

</body>
</html>