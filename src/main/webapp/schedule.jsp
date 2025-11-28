<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Schedule</title>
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

        .view-toggle {
            display: flex;
            gap: 10px;
        }

        .toggle-btn {
            padding: 10px 20px;
            border: 2px solid #667eea;
            background: white;
            color: #667eea;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
            font-weight: 600;
        }

        .toggle-btn:hover, .toggle-btn.active {
            background: #667eea;
            color: white;
        }

        .calendar-section {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        .calendar-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .month-display {
            font-size: 1.8em;
            font-weight: bold;
            color: #333;
        }

        .nav-buttons {
            display: flex;
            gap: 10px;
        }

        .nav-btn {
            padding: 10px 15px;
            border: none;
            background: #667eea;
            color: white;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1.2em;
            transition: all 0.3s;
        }

        .nav-btn:hover {
            background: #5568d3;
            transform: scale(1.1);
        }

        .calendar-grid {
            display: grid;
            grid-template-columns: repeat(7, 1fr);
            gap: 10px;
        }

        .day-header {
            text-align: center;
            font-weight: bold;
            color: #667eea;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 8px;
        }

        .day-cell {
            min-height: 100px;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 8px;
            border: 2px solid transparent;
            transition: all 0.3s;
            cursor: pointer;
        }

        .day-cell:hover {
            border-color: #667eea;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .day-number {
            font-weight: bold;
            color: #333;
            margin-bottom: 8px;
        }

        .day-cell.today {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .day-cell.today .day-number {
            color: white;
        }

        .event-item {
            background: white;
            padding: 5px 8px;
            border-radius: 5px;
            font-size: 0.85em;
            margin-bottom: 5px;
            border-left: 3px solid #667eea;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .event-item.practice {
            border-left-color: #28a745;
        }

        .event-item.match {
            border-left-color: #dc3545;
        }

        .event-item.meeting {
            border-left-color: #ffc107;
        }

        .list-view {
            display: none;
        }

        .list-view.active {
            display: block;
        }

        .event-card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 15px;
            border-left: 5px solid #667eea;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            transition: all 0.3s;
        }

        .event-card:hover {
            transform: translateX(5px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.15);
        }

        .event-card.practice {
            border-left-color: #28a745;
        }

        .event-card.match {
            border-left-color: #dc3545;
        }

        .event-card.meeting {
            border-left-color: #ffc107;
        }

        .event-date {
            color: #667eea;
            font-weight: bold;
            font-size: 0.9em;
            margin-bottom: 5px;
        }

        .event-title {
            font-size: 1.3em;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .event-details {
            display: flex;
            gap: 20px;
            color: #666;
            font-size: 0.95em;
        }

        .event-detail {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .legend {
            display: flex;
            gap: 20px;
            margin-top: 20px;
            padding: 15px;
            background: #f8f9fa;
            border-radius: 8px;
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .legend-color {
            width: 20px;
            height: 20px;
            border-radius: 4px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>📅 Schedule</h1>
            <div class="view-toggle">
                <button class="toggle-btn active" onclick="toggleView('calendar')">Calendar View</button>
                <button class="toggle-btn" onclick="toggleView('list')">List View</button>
            </div>
        </div>

        <div id="calendarView" class="calendar-section">
            <div class="calendar-header">
                <div class="month-display">November 2024</div>
                <div class="nav-buttons">
                    <button class="nav-btn" onclick="previousMonth()">◀</button>
                    <button class="nav-btn" onclick="nextMonth()">▶</button>
                </div>
            </div>

            <div class="calendar-grid">
                <div class="day-header">Sun</div>
                <div class="day-header">Mon</div>
                <div class="day-header">Tue</div>
                <div class="day-header">Wed</div>
                <div class="day-header">Thu</div>
                <div class="day-header">Fri</div>
                <div class="day-header">Sat</div>

                <div class="day-cell"></div>
                <div class="day-cell"></div>
                <div class="day-cell"></div>
                <div class="day-cell"></div>
                <div class="day-cell"></div>
                <div class="day-cell">
                    <div class="day-number">1</div>
                    <div class="event-item practice">Practice 9AM</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">2</div>
                </div>

                <div class="day-cell">
                    <div class="day-number">3</div>
                    <div class="event-item match">Match vs Eagles</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">4</div>
                    <div class="event-item practice">Training</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">5</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">6</div>
                    <div class="event-item meeting">Team Meeting</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">7</div>
                    <div class="event-item practice">Practice 8AM</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">8</div>
                    <div class="event-item practice">Gym Session</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">9</div>
                </div>

                <div class="day-cell">
                    <div class="day-number">10</div>
                    <div class="event-item match">Away Game</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">11</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">12</div>
                    <div class="event-item practice">Training</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">13</div>
                    <div class="event-item meeting">Strategy</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">14</div>
                    <div class="event-item practice">Practice</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">15</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">16</div>
                </div>

                <div class="day-cell">
                    <div class="day-number">17</div>
                    <div class="event-item match">Home Game</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">18</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">19</div>
                    <div class="event-item practice">Training</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">20</div>
                    <div class="event-item practice">Practice</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">21</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">22</div>
                    <div class="event-item meeting">Review</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">23</div>
                </div>

                <div class="day-cell">
                    <div class="day-number">24</div>
                    <div class="event-item match">Tournament</div>
                </div>
                <div class="day-cell today">
                    <div class="day-number">25</div>
                    <div class="event-item">Rest Day</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">26</div>
                    <div class="event-item practice">Training</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">27</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">28</div>
                    <div class="event-item practice">Practice</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">29</div>
                </div>
                <div class="day-cell">
                    <div class="day-number">30</div>
                    <div class="event-item match">Final Match</div>
                </div>
            </div>

            <div class="legend">
                <div class="legend-item">
                    <div class="legend-color" style="background: #dc3545;"></div>
                    <span>Match</span>
                </div>
                <div class="legend-item">
                    <div class="legend-color" style="background: #28a745;"></div>
                    <span>Practice</span>
                </div>
                <div class="legend-item">
                    <div class="legend-color" style="background: #ffc107;"></div>
                    <span>Meeting</span>
                </div>
            </div>
        </div>

        <div id="listView" class="calendar-section list-view">
            <h2 style="margin-bottom: 20px; color: #333;">Upcoming Events</h2>

            <div class="event-card match">
                <div class="event-date">📅 November 24, 2024</div>
                <div class="event-title">Championship Tournament</div>
                <div class="event-details">
                    <div class="event-detail">🕐 2:00 PM - 5:00 PM</div>
                    <div class="event-detail">📍 Central Stadium</div>
                    <div class="event-detail">👥 vs Thunder Squad</div>
                </div>
            </div>

            <div class="event-card practice">
                <div class="event-date">📅 November 26, 2024</div>
                <div class="event-title">Team Training Session</div>
                <div class="event-details">
                    <div class="event-detail">🕐 9:00 AM - 11:00 AM</div>
                    <div class="event-detail">📍 Training Ground A</div>
                    <div class="event-detail">👤 Coach Smith</div>
                </div>
            </div>

            <div class="event-card practice">
                <div class="event-date">📅 November 28, 2024</div>
                <div class="event-title">Tactical Practice</div>
                <div class="event-details">
                    <div class="event-detail">🕐 3:00 PM - 5:00 PM</div>
                    <div class="event-detail">📍 Indoor Facility</div>
                    <div class="event-detail">⚽ Focus: Defense</div>
                </div>
            </div>

            <div class="event-card match">
                <div class="event-date">📅 November 30, 2024</div>
                <div class="event-title">Final Home Match</div>
                <div class="event-details">
                    <div class="event-detail">🕐 7:00 PM - 9:00 PM</div>
                    <div class="event-detail">📍 Home Stadium</div>
                    <div class="event-detail">👥 vs Phoenix United</div>
                </div>
            </div>

            <div class="event-card meeting">
                <div class="event-date">📅 December 1, 2024</div>
                <div class="event-title">Season Review Meeting</div>
                <div class="event-details">
                    <div class="event-detail">🕐 10:00 AM - 12:00 PM</div>
                    <div class="event-detail">📍 Conference Room B</div>
                    <div class="event-detail">👥 All Team Members</div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function toggleView(view) {
            const calendarView = document.getElementById('calendarView');
            const listView = document.getElementById('listView');
            const buttons = document.querySelectorAll('.toggle-btn');

            buttons.forEach(btn => btn.classList.remove('active'));

            if (view === 'calendar') {
                calendarView.style.display = 'block';
                listView.classList.remove('active');
                buttons[0].classList.add('active');
            } else {
                calendarView.style.display = 'none';
                listView.classList.add('active');
                buttons[1].classList.add('active');
            }
        }

        function previousMonth() {
            alert('Previous month functionality - would update calendar');
        }

        function nextMonth() {
            alert('Next month functionality - would update calendar');
        }
    </script>
</body>
</html>