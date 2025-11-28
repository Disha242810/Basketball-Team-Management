<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Performance</title>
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
        }

        .header h1 {
            color: #667eea;
            font-size: 2em;
        }

        .metrics-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .metric-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            transition: transform 0.3s;
        }

        .metric-card:hover {
            transform: translateY(-5px);
        }

        .metric-icon {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 15px;
            font-size: 1.5em;
        }

        .metric-value {
            font-size: 2.5em;
            font-weight: bold;
            color: #333;
            margin-bottom: 5px;
        }

        .metric-label {
            color: #666;
            font-size: 1em;
            margin-bottom: 10px;
        }

        .metric-change {
            display: inline-block;
            padding: 5px 10px;
            border-radius: 5px;
            font-size: 0.9em;
            font-weight: bold;
        }

        .positive {
            background: #d4edda;
            color: #155724;
        }

        .negative {
            background: #f8d7da;
            color: #721c24;
        }

        .chart-section {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .chart-title {
            font-size: 1.5em;
            color: #333;
            font-weight: bold;
        }

        .filter-buttons {
            display: flex;
            gap: 10px;
        }

        .filter-btn {
            padding: 8px 15px;
            border: 1px solid #ddd;
            background: white;
            border-radius: 5px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .filter-btn:hover, .filter-btn.active {
            background: #667eea;
            color: white;
            border-color: #667eea;
        }

        .chart-placeholder {
            height: 300px;
            background: linear-gradient(to top, #f8f9fa 0%, white 100%);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #999;
            font-size: 1.2em;
            border: 2px dashed #ddd;
        }

        .performance-table {
            width: 100%;
            border-collapse: collapse;
        }

        .performance-table th {
            background: #667eea;
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
        }

        .performance-table td {
            padding: 15px;
            border-bottom: 1px solid #f0f0f0;
            color: #333;
        }

        .performance-table tr:hover {
            background: #f8f9fa;
        }

        .progress-bar {
            width: 100%;
            height: 8px;
            background: #e0e0e0;
            border-radius: 4px;
            overflow: hidden;
            margin-top: 5px;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
            border-radius: 4px;
            transition: width 0.3s;
        }

        .rating-badge {
            display: inline-block;
            padding: 5px 12px;
            border-radius: 15px;
            font-size: 0.9em;
            font-weight: bold;
        }

        .rating-excellent {
            background: #d4edda;
            color: #155724;
        }

        .rating-good {
            background: #d1ecf1;
            color: #0c5460;
        }

        .rating-average {
            background: #fff3cd;
            color: #856404;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1> Performance Analytics</h1>
        </div>

        <div class="metrics-grid">
            <div class="metric-card">
                <div class="metric-icon"></div>
                <div class="metric-value">92%</div>
                <div class="metric-label">Overall Performance</div>
                <span class="metric-change positive">↑ 5% from last month</span>
            </div>

            <div class="metric-card">
                <div class="metric-icon">⚡</div>
                <div class="metric-value">4.7</div>
                <div class="metric-label">Average Rating</div>
                <span class="metric-change positive">↑ 0.3 points</span>
            </div>

            <div class="metric-card">
                <div class="metric-icon"></div>
                <div class="metric-value">87%</div>
                <div class="metric-label">Win Rate</div>
                <span class="metric-change positive">↑ 12%</span>
            </div>

            <div class="metric-card">
                <div class="metric-icon">⏱</div>
                <div class="metric-value">42.5</div>
                <div class="metric-label">Avg Minutes Played</div>
                <span class="metric-change negative">↓ 2.5 min</span>
            </div>
        </div>

        <div class="chart-section">
            <div class="chart-header">
                <div class="chart-title">Performance Trends</div>
                <div class="filter-buttons">
                    <button class="filter-btn active" onclick="setFilter('week')">Week</button>
                    <button class="filter-btn" onclick="setFilter('month')">Month</button>
                    <button class="filter-btn" onclick="setFilter('year')">Year</button>
                </div>
            </div>
            <div class="chart-placeholder">
                 Performance Chart (Integration with Chart.js recommended)
            </div>
        </div>

        <div class="chart-section">
            <div class="chart-title" style="margin-bottom: 20px;">Recent Matches Performance</div>
            <table class="performance-table">
                <thead>
                    <tr>
                        <th>Date</th>
                        <th>Opponent</th>
                        <th>Result</th>
                        <th>Points</th>
                        <th>Rating</th>
                        <th>Performance</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Nov 20, 2024</td>
                        <td>Lightning FC</td>
                        <td><strong style="color: #28a745;">Won 3-2</strong></td>
                        <td>25</td>
                        <td><span class="rating-badge rating-excellent">9.2</span></td>
                        <td>
                            <div style="width: 100%;">
                                <div class="progress-bar">
                                    <div class="progress-fill" style="width: 92%;"></div>
                                </div>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>Nov 17, 2024</td>
                        <td>Storm United</td>
                        <td><strong style="color: #28a745;">Won 4-1</strong></td>
                        <td>32</td>
                        <td><span class="rating-badge rating-excellent">9.5</span></td>
                        <td>
                            <div style="width: 100%;">
                                <div class="progress-bar">
                                    <div class="progress-fill" style="width: 95%;"></div>
                                </div>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>Nov 14, 2024</td>
                        <td>Phoenix Squad</td>
                        <td><strong style="color: #ffc107;">Draw 2-2</strong></td>
                        <td>18</td>
                        <td><span class="rating-badge rating-good">7.8</span></td>
                        <td>
                            <div style="width: 100%;">
                                <div class="progress-bar">
                                    <div class="progress-fill" style="width: 78%;"></div>
                                </div>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>Nov 10, 2024</td>
                        <td>Titan Warriors</td>
                        <td><strong style="color: #dc3545;">Lost 1-3</strong></td>
                        <td>12</td>
                        <td><span class="rating-badge rating-average">6.5</span></td>
                        <td>
                            <div style="width: 100%;">
                                <div class="progress-bar">
                                    <div class="progress-fill" style="width: 65%;"></div>
                                </div>
                            </div>
                        </td>
                    </tr>
                    <tr>
                        <td>Nov 7, 2024</td>
                        <td>Eagles FC</td>
                        <td><strong style="color: #28a745;">Won 5-2</strong></td>
                        <td>38</td>
                        <td><span class="rating-badge rating-excellent">9.8</span></td>
                        <td>
                            <div style="width: 100%;">
                                <div class="progress-bar">
                                    <div class="progress-fill" style="width: 98%;"></div>
                                </div>
                            </div>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

    <script>
        function setFilter(period) {
            const buttons = document.querySelectorAll('.filter-btn');
            buttons.forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');
            console.log('Filter changed to:', period);
        }
    </script>
</body>
</html>