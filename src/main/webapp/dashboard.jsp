<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Basketball Team Dashboard</title>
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

/* Topbar */
.topbar {
  background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
  padding: 35px 40px;
  border-radius: 20px;
  margin-bottom: 35px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.4);
  border: 1px solid rgba(255, 255, 255, 0.05);
  position: relative;
  overflow: hidden;
}

.topbar::before {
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

.topbar h1 {
  color: #fff;
  font-size: 32px;
  margin-bottom: 20px;
  font-weight: 700;
  display: flex;
  align-items: center;
  gap: 15px;
  position: relative;
  z-index: 1;
}

.welcome-icon {
  font-size: 36px;
}

.player-info {
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
  font-size: 14px;
  position: relative;
  z-index: 1;
}

.info-item {
  display: flex;
  align-items: center;
  gap: 10px;
  color: #fff;
  background: rgba(255, 255, 255, 0.05);
  padding: 12px 20px;
  border-radius: 12px;
  border: 1px solid rgba(255, 255, 255, 0.1);
  backdrop-filter: blur(10px);
}

.info-label {
  font-weight: 600;
  color: #8b92b8;
  font-size: 13px;
}

.info-value {
  color: #ff6b35;
  font-weight: 700;
}

/* Dashboard Cards */
.cards {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
  gap: 25px;
  margin-bottom: 35px;
}

.card {
  background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
  padding: 30px;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
  transition: all 0.4s ease;
  position: relative;
  overflow: hidden;
  border: 1px solid rgba(255, 255, 255, 0.05);
}

.card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: linear-gradient(135deg, rgba(255, 107, 53, 0.1) 0%, transparent 100%);
  opacity: 0;
  transition: opacity 0.4s ease;
}

.card:hover {
  transform: translateY(-10px) scale(1.02);
  box-shadow: 0 20px 50px rgba(255, 107, 53, 0.2);
  border-color: rgba(255, 107, 53, 0.3);
}

.card:hover::before {
  opacity: 1;
}

.card-icon {
  font-size: 40px;
  margin-bottom: 15px;
  display: block;
  filter: drop-shadow(0 0 10px rgba(255, 107, 53, 0.5));
}

.card h3 {
  color: #8b92b8;
  font-size: 14px;
  font-weight: 600;
  text-transform: uppercase;
  letter-spacing: 1px;
  margin-bottom: 15px;
}

.card p {
  color: #fff;
  font-size: 42px;
  font-weight: 800;
  margin-top: 10px;
  position: relative;
  z-index: 1;
}

.card-subtitle {
  color: #5a607f;
  font-size: 13px;
  margin-top: 10px;
  font-weight: 500;
}

/* Stats Section */
.stats-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 25px;
  margin-bottom: 35px;
}

.stat-card {
  background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
  padding: 35px;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
  border: 1px solid rgba(255, 255, 255, 0.05);
  transition: all 0.3s ease;
}

.stat-card:hover {
  transform: translateY(-5px);
  box-shadow: 0 15px 50px rgba(255, 107, 53, 0.15);
}

.stat-card h3 {
  color: #fff;
  margin-bottom: 25px;
  font-size: 20px;
  font-weight: 700;
  display: flex;
  align-items: center;
  gap: 10px;
}

.stat-icon {
  font-size: 24px;
  color: #ff6b35;
}

.stat-item {
  display: flex;
  justify-content: space-between;
  padding: 15px 0;
  border-bottom: 1px solid rgba(255, 255, 255, 0.05);
  font-size: 15px;
  align-items: center;
}

.stat-item:last-child {
  border-bottom: none;
  padding-bottom: 0;
}

.stat-label {
  color: #8b92b8;
  font-weight: 500;
}

.stat-value {
  font-weight: 700;
  color: #fff;
  font-size: 18px;
  background: linear-gradient(90deg, #ff6b35, #f7931e);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
}

/* Activity Section */
.activity {
  background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
  padding: 35px;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.3);
  margin-bottom: 35px;
  border: 1px solid rgba(255, 255, 255, 0.05);
}

.activity h2 {
  color: #fff;
  margin-bottom: 25px;
  font-size: 22px;
  font-weight: 700;
  display: flex;
  align-items: center;
  gap: 12px;
}

.activity-icon {
  font-size: 26px;
  color: #ff6b35;
}

.activity ul {
  list-style: none;
}

.activity li {
  padding: 18px 20px;
  margin: 12px 0;
  background: rgba(255, 255, 255, 0.02);
  border-radius: 12px;
  color: #8b92b8;
  font-size: 15px;
  border-left: 3px solid #ff6b35;
  transition: all 0.3s ease;
  position: relative;
  padding-left: 50px;
}

.activity li::before {
  content: '';
  position: absolute;
  left: 18px;
  font-size: 20px;
  filter: grayscale(50%);
}

.activity li:hover {
  background: rgba(255, 107, 53, 0.08);
  transform: translateX(8px);
  color: #fff;
  border-left-color: #f7931e;
}

.activity li:hover::before {
  filter: grayscale(0%);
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

  .cards,
  .stats-grid {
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
        <a href="dashboard.jsp" class="active">
          <span class="nav-icon"></span>
          <span>Dashboard</span>
        </a>
      </li>
      <li>
        <a href="profile.jsp">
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

    <!-- Topbar -->
    <header class="topbar">
      <%
        String mob, pass, playerName = "", playerEmail = "", playerPosition = "";
        int points = 0, games = 0, assists = 0;
        double rating = 0.0;

        mob = (String) session.getAttribute("smob");
        pass = (String) session.getAttribute("spass");

        String url = "jdbc:mysql://localhost:3306/aimlb";
        String user = "root";
        String password = "Divy@nshi2601";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(url, user, password);
            Statement stmt = conn.createStatement();
            ResultSet rs = stmt.executeQuery("SELECT * FROM student WHERE mobile='" + mob + "'");

            if(rs.next()) {
                playerName = rs.getString("name");
                playerEmail = rs.getString("email");

                playerPosition = "Point Guard";
                points = 245;
                games = 18;
                assists = 89;
                rating = 8.7;
            }
            conn.close();
        } catch (Exception e) {
            out.println("<p style='color:#ff6b35;'>Error: " + e.getMessage() + "</p>");
        }
      %>

      <h1><span class="welcome-icon"></span> Welcome back, <%= playerName %></h1>

      <div class="player-info">
        <div class="info-item">
          <span class="info-label">Mobile</span>
          <span class="info-value"><%= mob %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Position</span>
          <span class="info-value"><%= playerPosition %></span>
        </div>
        <div class="info-item">
          <span class="info-label">Jersey</span>
          <span class="info-value">#23</span>
        </div>
        <div class="info-item">
          <span class="info-label">Rating</span>
          <span class="info-value"><%= rating %></span>
        </div>
      </div>
    </header>

    <!-- Dashboard Cards -->
    <section class="cards">
      <div class="card">
        <span class="card-icon"></span>
        <h3>Total Points</h3>
        <p><%= points %></p>
        <p class="card-subtitle">This Season</p>
      </div>

      <div class="card">
        <span class="card-icon"></span>
        <h3>Games Played</h3>
        <p><%= games %></p>
        <p class="card-subtitle">Out of 20</p>
      </div>

      <div class="card">
        <span class="card-icon"></span>
        <h3>Total Assists</h3>
        <p><%= assists %></p>
        <p class="card-subtitle">This Season</p>
      </div>

      <div class="card">
        <span class="card-icon"></span>
        <h3>Next Game</h3>
        <p style="font-size: 20px; font-weight: 600;">vs Warriors</p>
        <p class="card-subtitle">Nov 25, 7:00 PM</p>
      </div>
    </section>

    <!-- Stats Grid -->
    <section class="stats-grid">
      <div class="stat-card">
        <h3><span class="stat-icon"></span> Season Statistics</h3>
        <div class="stat-item">
          <span class="stat-label">Points Per Game</span>
          <span class="stat-value">13.6</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Total Assists</span>
          <span class="stat-value"><%= assists %></span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Rebounds</span>
          <span class="stat-value">67</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Steals</span>
          <span class="stat-value">34</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Field Goal %</span>
          <span class="stat-value">45.8%</span>
        </div>
      </div>

      <div class="stat-card">
        <h3><span class="stat-icon"></span> Team Rankings</h3>
        <div class="stat-item">
          <span class="stat-label">League Position</span>
          <span class="stat-value">2nd Place</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Total Wins</span>
          <span class="stat-value">14</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Total Losses</span>
          <span class="stat-value">4</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Win Percentage</span>
          <span class="stat-value">77.8%</span>
        </div>
        <div class="stat-item">
          <span class="stat-label">Points Per Game</span>
          <span class="stat-value">102.5</span>
        </div>
      </div>
    </section>

    <!-- Recent Activity -->
    <section class="activity">
      <h2><span class="activity-icon"></span> Recent Updates</h2>
      <ul>
        <li>Outstanding performance in last game! Scored <%= points > 0 ? "24" : "0" %> points against Titans</li>
        <li>Practice session scheduled for tomorrow at 6:00 AM</li>
        <li>Team advanced to semi-finals of City Championship</li>
        <li>New strength training program starting next week</li>
        <li>Game highlights uploaded for Warriors vs Titans match</li>
      </ul>
    </section>

  </main>
</div>

</body>
</html>