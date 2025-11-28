<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Messages</title>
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

        .messaging-container {
            display: grid;
            grid-template-columns: 350px 1fr;
            gap: 20px;
            height: calc(100vh - 160px);
        }

        .conversations-panel {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            overflow: hidden;
        }

        .search-section {
            padding: 20px;
            border-bottom: 2px solid #f0f0f0;
        }

        .search-input {
            width: 100%;
            padding: 12px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 1em;
        }

        .search-input:focus {
            outline: none;
            border-color: #667eea;
        }

        .conversations-list {
            flex: 1;
            overflow-y: auto;
        }

        .conversation-item {
            padding: 15px 20px;
            border-bottom: 1px solid #f0f0f0;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .conversation-item:hover {
            background: #f8f9fa;
        }

        .conversation-item.active {
            background: #e8ecff;
            border-left: 4px solid #667eea;
        }

        .avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            font-size: 1.2em;
            flex-shrink: 0;
        }

        .conversation-info {
            flex: 1;
            min-width: 0;
        }

        .conversation-name {
            font-weight: bold;
            color: #333;
            margin-bottom: 5px;
        }

        .conversation-preview {
            color: #666;
            font-size: 0.9em;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        .conversation-meta {
            display: flex;
            flex-direction: column;
            align-items: flex-end;
            gap: 5px;
        }

        .conversation-time {
            color: #999;
            font-size: 0.8em;
        }

        .unread-badge {
            background: #667eea;
            color: white;
            border-radius: 50%;
            width: 24px;
            height: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 0.8em;
            font-weight: bold;
        }

        .chat-panel {
            background: white;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            display: flex;
            flex-direction: column;
            overflow: hidden;
        }

        .chat-header {
            padding: 20px;
            border-bottom: 2px solid #f0f0f0;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .chat-user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .chat-user-name {
            font-weight: bold;
            color: #333;
            font-size: 1.2em;
        }

        .chat-user-status {
            color: #28a745;
            font-size: 0.9em;
        }

        .chat-actions {
            display: flex;
            gap: 10px;
        }

        .action-btn {
            padding: 8px 12px;
            border: none;
            background: #f8f9fa;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1.2em;
            transition: all 0.3s;
        }

        .action-btn:hover {
            background: #667eea;
            color: white;
        }

        .messages-area {
            flex: 1;
            overflow-y: auto;
            padding: 20px;
            background: #f8f9fa;
        }

        .message {
            margin-bottom: 20px;
            display: flex;
            gap: 10px;
        }

        .message.sent {
            flex-direction: row-reverse;
        }

        .message-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: bold;
            flex-shrink: 0;
        }

        .message-content {
            max-width: 60%;
        }

        .message-bubble {
            padding: 12px 16px;
            border-radius: 15px;
            margin-bottom: 5px;
            word-wrap: break-word;
        }

        .message.received .message-bubble {
            background: white;
            color: #333;
            border-bottom-left-radius: 5px;
        }

        .message.sent .message-bubble {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-bottom-right-radius: 5px;
            margin-left: auto;
        }

        .message-time {
            font-size: 0.8em;
            color: #999;
            padding: 0 5px;
        }

        .message.sent .message-time {
            text-align: right;
        }

        .input-area {
            padding: 20px;
            border-top: 2px solid #f0f0f0;
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .attachment-btn {
            padding: 12px;
            border: none;
            background: #f8f9fa;
            border-radius: 50%;
            cursor: pointer;
            font-size: 1.2em;
            transition: all 0.3s;
        }

        .attachment-btn:hover {
            background: #667eea;
            color: white;
        }

        .message-input {
            flex: 1;
            padding: 12px 16px;
            border: 2px solid #e0e0e0;
            border-radius: 25px;
            font-size: 1em;
            resize: none;
        }

        .message-input:focus {
            outline: none;
            border-color: #667eea;
        }

        .send-btn {
            padding: 12px 24px;
            border: none;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 25px;
            cursor: pointer;
            font-weight: bold;
            transition: all 0.3s;
        }

        .send-btn:hover {
            transform: scale(1.05);
            box-shadow: 0 4px 8px rgba(102, 126, 234, 0.3);
        }

        .empty-state {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            height: 100%;
            color: #999;
        }

        .empty-state-icon {
            font-size: 4em;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>💬 Messages</h1>
        </div>

        <div class="messaging-container">
            <!-- Conversations Panel -->
            <div class="conversations-panel">
                <div class="search-section">
                    <input type="text" class="search-input" placeholder="Search conversations...">
                </div>

                <div class="conversations-list">
                    <div class="conversation-item active" onclick="selectConversation(this, 'Coach Smith')">
                        <div class="avatar">CS</div>
                        <div class="conversation-info">
                            <div class="conversation-name">Coach Smith</div>
                            <div class="conversation-preview">Great practice today! Keep it up...</div>
                        </div>
                        <div class="conversation-meta">
                            <div class="conversation-time">10:30 AM</div>
                            <div class="unread-badge">3</div>
                        </div>
                    </div>

                    <div class="conversation-item" onclick="selectConversation(this, 'Team Captain')">
                        <div class="avatar">TC</div>
                        <div class="conversation-info">
                            <div class="conversation-name">Team Captain</div>
                            <div class="conversation-preview">Meeting at 3 PM tomorrow</div>
                        </div>
                        <div class="conversation-meta">
                            <div class="conversation-time">Yesterday</div>
                        </div>
                    </div>

                    <div class="conversation-item" onclick="selectConversation(this, 'Sarah Johnson')">
                        <div class="avatar">SJ</div>
                        <div class="conversation-info">
                            <div class="conversation-name">Sarah Johnson</div>
                            <div class="conversation-preview">Did you see the game highlights?</div>
                        </div>
                        <div class="conversation-meta">
                            <div class="conversation-time">Yesterday</div>
                            <div class="unread-badge">1</div>
                        </div>
                    </div>

                    <div class="conversation-item" onclick="selectConversation(this, 'Thunder Squad')">
                        <div class="avatar">TS</div>
                        <div class="conversation-info">
                            <div class="conversation-name">Thunder Squad</div>
                            <div class="conversation-preview">Mike: Ready for tomorrow's match!</div>
                        </div>
                        <div class="conversation-meta">
                            <div class="conversation-time">2 days ago</div>
                        </div>
                    </div>

                    <div class="conversation-item" onclick="selectConversation(this, 'Dr. Martinez')">
                        <div class="avatar">DM</div>
                        <div class="conversation-info">
                            <div class="conversation-name">Dr. Martinez</div>
                            <div class="conversation-preview">Your recovery is going well</div>
                        </div>
                        <div class="conversation-meta">
                            <div class="conversation-time">3 days ago</div>
                        </div>
                    </div>

                    <div class="conversation-item" onclick="selectConversation(this, 'League Office')">
                        <div class="avatar">LO</div>
                        <div class="conversation-info">
                            <div class="conversation-name">League Office</div>
                            <div class="conversation-preview">Schedule update for next month</div>
                        </div>
                        <div class="conversation-meta">
                            <div class="conversation-time">1 week ago</div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Chat Panel -->
            <div class="chat-panel">
                <div class="chat-header">
                    <div class="chat-user-info">
                        <div class="avatar">CS</div>
                        <div>
                            <div class="chat-user-name">Coach Smith</div>
                            <div class="chat-user-status"> Online</div>
                        </div>
                    </div>
                    <div class="chat-actions">
                        <button class="action-btn" title="Call"></button>
                        <button class="action-btn" title="Video Call"></button>
                        <button class="action-btn" title="More">⋯</button>
                    </div>
                </div>

                <div class="messages-area" id="messagesArea">
                    <div class="message received">
                        <div class="message-avatar">CS</div>
                        <div class="message-content">
                            <div class="message-bubble">
                                Hey! Great job at practice today. Your passing accuracy has really improved.
                            </div>
                            <div class="message-time">9:15 AM</div>
                        </div>
                    </div>

                    <div class="message sent">
                        <div class="message-avatar">YO</div>
                        <div class="message-content">
                            <div class="message-bubble">
                                Thanks Coach! I've been working on it a lot.
                            </div>
                            <div class="message-time">9:18 AM</div>
                        </div>
                    </div>

                    <div class="message received">
                        <div class="message-avatar">CS</div>
                        <div class="message-content">
                            <div class="message-bubble">
                                I can tell. Keep up the good work. We have a big match coming up this weekend.
                            </div>
                            <div class="message-time">9:20 AM</div>
                        </div>
                    </div>

                    <div class="message received">
                        <div class="message-avatar">CS</div>
                        <div class="message-content">
                            <div class="message-bubble">
                                Make sure you get plenty of rest and stay hydrated. We need you at your best!
                            </div>
                            <div class="message-time">9:21 AM</div>
                        </div>
                    </div>

                    <div class="message sent">
                        <div class="message-avatar">YO</div>
                        <div class="message-content">
                            <div class="message-bubble">
                                Absolutely! I'm ready to give it my all.
                            </div>
                            <div class="message-time">9:25 AM</div>
                        </div>
                    </div>

                    <div class="message received">
                        <div class="message-avatar">CS</div>
                        <div class="message-content">
                            <div class="message-bubble">
                                That's what I like to hear! See you at tomorrow's session at 8 AM sharp.
                            </div>
                            <div class="message-time">10:30 AM</div>
                        </div>
                    </div>
                </div>

                <div class="input-area">
                    <button class="attachment-btn" title="Attach file"></button>
                    <textarea class="message-input" placeholder="Type a message..." rows="1" id="messageInput"></textarea>
                    <button class="send-btn" onclick="sendMessage()">Send</button>
                </div>
            </div>
        </div>
    </div>

    <script>
        function selectConversation(element, name) {
            // Remove active class from all conversations
            document.querySelectorAll('.conversation-item').forEach(item => {
                item.classList.remove('active');
            });

            // Add active class to selected conversation
            element.classList.add('active');

            // Update chat header
            document.querySelector('.chat-user-name').textContent = name;

            // Remove unread badge if exists
            const badge = element.querySelector('.unread-badge');
            if (badge) {
                badge.remove();
            }
        }

        function sendMessage() {
            const input = document.getElementById('messageInput');
            const message = input.value.trim();

            if (message) {
                const messagesArea = document.getElementById('messagesArea');
                const now = new Date();
                const time = now.toLocaleTimeString('en-US', { hour: 'numeric', minute: '2-digit' });

                const messageHtml = `
                    <div class="message sent">
                        <div class="message-avatar">YO</div>
                        <div class="message-content">
                            <div class="message-bubble">${message}</div>
                            <div class="message-time">${time}</div>
                        </div>
                    </div>
                `;

                messagesArea.insertAdjacentHTML('beforeend', messageHtml);
                messagesArea.scrollTop = messagesArea.scrollHeight;
                input.value = '';
            }
        }

        // Auto-resize textarea
        document.getElementById('messageInput').addEventListener('input', function() {
            this.style.height = 'auto';
            this.style.height = Math.min(this.scrollHeight, 150) + 'px';
        });

        // Send message on Enter key
        document.getElementById('messageInput').addEventListener('keypress', function(e) {
            if (e.key === 'Enter' && !e.shiftKey) {
                e.preventDefault();
                sendMessage();
            }
        });

        // Scroll to bottom on load
        window.addEventListener('load', function() {
            const messagesArea = document.getElementById('messagesArea');
            messagesArea.scrollTop = messagesArea.scrollHeight;
        });
    </script>
</body>
</html>