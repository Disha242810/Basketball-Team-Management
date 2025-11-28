<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Games</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            max-width: 1400px;
            margin: 0 auto;
        }

        .header {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            color: #667eea;
            font-size: 2em;
        }

        .filter-section {
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .filter-select {
            padding: 10px 15px;
            border: 2px solid #667eea;
            border-radius: 8px;
            background: white;
            color: #667eea;
            font-weight: 600;
            cursor: pointer;
        }

        .search-box {
            padding: 10px 15px;
            border: 2px solid #667eea;
            border-radius: 8px;
            width: 250px;
        }

        .stats-overview {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .stat-box {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            text-align: center;
        }

        .stat-number {
            font-size: 2.5em;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 10px;
        }

        .stat-label {
            color: #666;
            font-size: 1em;
        }

        .games-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 20px;
        }

        .game-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: all 0.3s;
        }

        .game-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 12px rgba(0, 0, 0, 0.15);
        }

        .game-header {
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .game-date {
            font-size: 0.9em;
            opacity: 0.9;
            margin-bottom: 5px;
        }

        .game-title {
            font-size: 1.3em;
            font-weight: bold;
            margin-bottom: 5px;
        }

        .game-location {
            font-size: 0.9em;
            opacity: 0.9;
        }

        .game-body {
            padding: 20px;
        }

        .score-display {
            display: flex;
            justify-content: space-around;
            align-items: center;
            margin-bottom: 20px;
            padding: 20px;
            background: #f8f9fa;
            border-radius: 8px;
        }

        .team {
            text-align: center;
            flex: 1;
        }

        .team-name {
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .team-score {
            font-size: 3em;
            font-weight: bold;
            color: #667eea;
        }

        .vs {
            font-size: 1.2em;
            color: #999;
            font-weight: bold;
        }

        .game-status {
            display: inline-block;
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.9em;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .status-completed {
            background: #d4edda;
            color: #155724;
        }

        .status-upcoming {
            background: #d1ecf1;
            color: #0c5460;
        }

        .status-live {
            background: #dc3545;
            color: white;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.7; }
        }

        .game-stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 10px;
            margin-bottom: 15px;
        }

        .mini-stat {
            text-align: center;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 5px;
        }

        .mini-stat-value {
            font-weight: bold;
            color: #667eea;
            font-size: 1.2em;
        }

        .mini-stat-label {
            font-size: 0.8em;
            color: #666;
            margin-top: 5px;
        }

        .game-actions {
            display: flex;
            gap: 10px;
        }

        .btn {
            flex: 1;
            padding: 10px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s;
        }

        .btn-primary {
            background: #667eea;
            color: white;
        }

        .btn-primary:hover {
            background: #5568d3;
        }

        .btn-secondary {
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
        }

        .btn-secondary:hover {
            background: #667eea;
            color: white;
        }

        .result-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 15px;
            font-size: 0.9em;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .result-win {
            background: #d4edda;
            color: #155724;
        }

        .result-loss {
            background: #f8d7da;
            color: #721c24;
        }

        .result-draw {
            background: #fff3cd;
            color: #856404;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🏆 Games</h1>
            <div class="filter-section">
                <input type="text" class="search-box" placeholder="Search games...">
                <select class="filter-select">
                    <option>All Games</option>
                    <option>Completed</option>
                    <option>Upcoming</option>
                    <option>Live</option>
                </select>
                <select class="filter-select">
                    <option>All Seasons</option>
                    <option>2024</option>
                    <option>2023</option>
                </select>
            </div>
        </div>

        <div class="stats-overview">
            <div class="stat-box">
                <div class="stat-number">127</div>
                <div class="stat-label">Total Games</div>
            </div>
            <div class="stat-box">
                <div class="stat-number">89</div>
                <div class="stat-label">Wins</div>
            </div>
            <div class="stat-box">
                <div class="stat-number">23</div>
                <div class="stat-label">Draws</div>
            </div>
            <div class="stat-box">
                <div class="stat-number">15</div>
                <div class="stat-label">Losses</div>
            </div>
            <div class="stat-box">
                <div class="stat-number">70%</div>
                <div class="stat-label">Win Rate</div>
            </div>
        </div>

        <div class="games-grid">
            <!-- Live Game -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-date"> Today, November 25, 2024</div>
                    <div class="game-title">League Championship</div>
                    <div class="game-location"> Central Stadium</div>
                </div>
                <div class="game-body">
                    <span class="game-status status-live"> LIVE - 2nd Half</span>
                    <div class="score-display">
                        <div class="team">
                            <div class="team-name">Thunder Squad</div>
                            <div class="team-score">3</div>
                        </div>
                        <div class="vs">VS</div>
                        <div class="team">
                            <div class="team-name">Lightning FC</div>
                            <div class="team-score">2</div>
                        </div>
                    </div>
                    <div class="game-stats">
                        <div class="mini-stat">
                            <div class="mini-stat-value">12</div>
                            <div class="mini-stat-label">Shots</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">58%</div>
                            <div class="mini-stat-label">Possession</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">3</div>
                            <div class="mini-stat-label">Corners</div>
                        </div>
                    </div>
                    <div class="game-actions">
                        <button class="btn btn-primary">Watch Live</button>
                        <button class="btn btn-secondary">Live Stats</button>
                    </div>
                </div>
            </div>

            <!-- Completed Game 1 -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-date"> November 20, 2024</div>
                    <div class="game-title">Regional Cup Final</div>
                    <div class="game-location"> Home Stadium</div>
                </div>
                <div class="game-body">
                    <span class="game-status status-completed">✓ Completed</span>
                    <span class="result-badge result-win">Victory</span>
                    <div class="score-display">
                        <div class="team">
                            <div class="team-name">Thunder Squad</div>
                            <div class="team-score">4</div>
                        </div>
                        <div class="vs">VS</div>
                        <div class="team">
                            <div class="team-name">Storm United</div>
                            <div class="team-score">1</div>
                        </div>
                    </div>
                    <div class="game-stats">
                        <div class="mini-stat">
                            <div class="mini-stat-value">18</div>
                            <div class="mini-stat-label">Shots</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">65%</div>
                            <div class="mini-stat-label">Possession</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">7</div>
                            <div class="mini-stat-label">Corners</div>
                        </div>
                    </div>
                    <div class="game-actions">
                        <button class="btn btn-primary">View Details</button>
                        <button class="btn btn-secondary">Highlights</button>
                    </div>
                </div>
            </div>

            <!-- Completed Game 2 -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-date"> November 17, 2024</div>
                    <div class="game-title">League Match</div>
                    <div class="game-location"> Phoenix Arena</div>
                </div>
                <div class="game-body">
                    <span class="game-status status-completed">✓ Completed</span>
                    <span class="result-badge result-draw">Draw</span>
                    <div class="score-display">
                        <div class="team">
                            <div class="team-name">Thunder Squad</div>
                            <div class="team-score">2</div>
                        </div>
                        <div class="vs">VS</div>
                        <div class="team">
                            <div class="team-name">Phoenix Squad</div>
                            <div class="team-score">2</div>
                        </div>
                    </div>
                    <div class="game-stats">
                        <div class="mini-stat">
                            <div class="mini-stat-value">14</div>
                            <div class="mini-stat-label">Shots</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">52%</div>
                            <div class="mini-stat-label">Possession</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">5</div>
                            <div class="mini-stat-label">Corners</div>
                        </div>
                    </div>
                    <div class="game-actions">
                        <button class="btn btn-primary">View Details</button>
                        <button class="btn btn-secondary">Highlights</button>
                    </div>
                </div>
            </div>

            <!-- Upcoming Game 1 -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-date"> November 30, 2024</div>
                    <div class="game-title">Season Finale</div>
                    <div class="game-location"> Home Stadium</div>
                </div>
                <div class="game-body">
                    <span class="game-status status-upcoming"> Upcoming</span>
                    <div class="score-display">
                        <div class="team">
                            <div class="team-name">Thunder Squad</div>
                            <div class="team-score">-</div>
                        </div>
                        <div class="vs">VS</div>
                        <div class="team">
                            <div class="team-name">Eagles FC</div>
                            <div class="team-score">-</div>
                        </div>
                    </div>
                    <div class="game-stats">
                        <div class="mini-stat">
                            <div class="mini-stat-value">7:00 PM</div>
                            <div class="mini-stat-label">Kick Off</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">5 days</div>
                            <div class="mini-stat-label">To Go</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">Home</div>
                            <div class="mini-stat-label">Venue</div>
                        </div>
                    </div>
                    <div class="game-actions">
                        <button class="btn btn-primary">Get Tickets</button>
                        <button class="btn btn-secondary">Set Reminder</button>
                    </div>
                </div>
            </div>

            <!-- Completed Game 3 -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-date"> November 14, 2024</div>
                    <div class="game-title">Cup Semi-Final</div>
                    <div class="game-location"> Titan Stadium</div>
                </div>
                <div class="game-body">
                    <span class="game-status status-completed">✓ Completed</span>
                    <span class="result-badge result-loss">Defeat</span>
                    <div class="score-display">
                        <div class="team">
                            <div class="team-name">Thunder Squad</div>
                            <div class="team-score">1</div>
                        </div>
                        <div class="vs">VS</div>
                        <div class="team">
                            <div class="team-name">Titan Warriors</div>
                            <div class="team-score">3</div>
                        </div>
                    </div>
                    <div class="game-stats">
                        <div class="mini-stat">
                            <div class="mini-stat-value">9</div>
                            <div class="mini-stat-label">Shots</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">45%</div>
                            <div class="mini-stat-label">Possession</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">3</div>
                            <div class="mini-stat-label">Corners</div>
                        </div>
                    </div>
                    <div class="game-actions">
                        <button class="btn btn-primary">View Details</button>
                        <button class="btn btn-secondary">Highlights</button>
                    </div>
                </div>
            </div>

            <!-- Upcoming Game 2 -->
            <div class="game-card">
                <div class="game-header">
                    <div class="game-date"> December 5, 2024</div>
                    <div class="game-title">Friendly Match</div>
                    <div class="game-location"> Training Ground</div>
                </div>
                <div class="game-body">
                    <span class="game-status status-upcoming"> Upcoming</span>
                    <div class="score-display">
                        <div class="team">
                            <div class="team-name">Thunder Squad</div>
                            <div class="team-score">-</div>
                        </div>
                        <div class="vs">VS</div>
                        <div class="team">
                            <div class="team-name">Wolves FC</div>
                            <div class="team-score">-</div>
                        </div>
                    </div>
                    <div class="game-stats">
                        <div class="mini-stat">
                            <div class="mini-stat-value">3:00 PM</div>
                            <div class="mini-stat-label">Kick Off</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">10 days</div>
                            <div class="mini-stat-label">To Go</div>
                        </div>
                        <div class="mini-stat">
                            <div class="mini-stat-value">Away</div>
                            <div class="mini-stat-label">Venue</div>
                        </div>
                    </div>
                    <div class="game-actions">
                        <button class="btn btn-primary">Get Tickets</button>
                        <button class="btn btn-secondary">Set Reminder</button>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>