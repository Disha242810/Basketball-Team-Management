<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Logging Out - Basketball Team Management</title>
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

body::after {
  content: '';
  position: absolute;
  width: 400px;
  height: 400px;
  background: radial-gradient(circle, rgba(247, 147, 30, 0.1) 0%, transparent 70%);
  border-radius: 50%;
  bottom: -100px;
  left: -100px;
  animation: pulse 5s ease-in-out infinite reverse;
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

.logout-container {
  background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
  border-radius: 24px;
  box-shadow: 0 25px 70px rgba(0, 0, 0, 0.6);
  padding: 60px 50px;
  max-width: 500px;
  width: 100%;
  text-align: center;
  animation: fadeIn 0.6s ease-out;
  position: relative;
  z-index: 1;
  border: 1px solid rgba(255, 255, 255, 0.1);
}

@keyframes fadeIn {
  from {
    opacity: 0;
    transform: scale(0.9) translateY(20px);
  }
  to {
    opacity: 1;
    transform: scale(1) translateY(0);
  }
}

.logout-icon {
  font-size: 96px;
  margin-bottom: 25px;
  animation: wave 1.5s ease-in-out infinite;
  filter: drop-shadow(0 0 25px rgba(255, 107, 53, 0.5));
  display: inline-block;
}

@keyframes wave {
  0%, 100% {
    transform: rotate(0deg) scale(1);
  }
  25% {
    transform: rotate(-15deg) scale(1.05);
  }
  75% {
    transform: rotate(15deg) scale(1.05);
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
  margin-bottom: 35px;
  line-height: 1.8;
  font-weight: 500;
}

.spinner {
  width: 60px;
  height: 60px;
  border: 5px solid rgba(255, 255, 255, 0.1);
  border-top: 5px solid #ff6b35;
  border-right: 5px solid #f7931e;
  border-radius: 50%;
  animation: spin 1s linear infinite;
  margin: 25px auto;
  position: relative;
}

.spinner::after {
  content: '';
  position: absolute;
  width: 40px;
  height: 40px;
  border: 3px solid transparent;
  border-top: 3px solid rgba(255, 107, 53, 0.5);
  border-radius: 50%;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  animation: spin 0.7s linear infinite reverse;
}

@keyframes spin {
  0% { transform: rotate(0deg); }
  100% { transform: rotate(360deg); }
}

.message {
  color: #ff6b35;
  font-size: 15px;
  font-weight: 700;
  margin-top: 25px;
  letter-spacing: 0.5px;
  text-transform: uppercase;
  animation: blink 1.5s ease-in-out infinite;
}

@keyframes blink {
  0%, 100% {
    opacity: 1;
  }
  50% {
    opacity: 0.5;
  }
}

.footer-note {
  margin-top: 35px;
  padding-top: 25px;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
  color: #5a607f;
  font-size: 14px;
  font-weight: 500;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
}

.basketball-emoji {
  font-size: 24px;
  animation: bounce 2s ease-in-out infinite;
  filter: drop-shadow(0 0 10px rgba(255, 107, 53, 0.4));
}

@keyframes bounce {
  0%, 100% {
    transform: translateY(0);
  }
  50% {
    transform: translateY(-10px);
  }
}

/* Progress bar */
.progress-container {
  width: 100%;
  height: 4px;
  background: rgba(255, 255, 255, 0.1);
  border-radius: 10px;
  margin-top: 30px;
  overflow: hidden;
}

.progress-bar {
  height: 100%;
  background: linear-gradient(90deg, #ff6b35, #f7931e);
  border-radius: 10px;
  animation: progress 2s ease-out forwards;
  box-shadow: 0 0 10px rgba(255, 107, 53, 0.5);
}

@keyframes progress {
  from {
    width: 0%;
  }
  to {
    width: 100%;
  }
}

/* Responsive */
@media (max-width: 600px) {
  .logout-container {
    padding: 40px 30px;
  }

  h2 {
    font-size: 26px;
  }

  .logout-icon {
    font-size: 72px;
  }
}
</style>
</head>
<body>

<div class="logout-container">
  <div class="logout-icon"></div>
  <h2>Logging Out...</h2>
  <p>Thank you for using Basketball Team Management System. Your session is being safely terminated.</p>

  <div class="spinner"></div>

  <p class="message">Redirecting to login page...</p>

  <div class="progress-container">
    <div class="progress-bar"></div>
  </div>

  <div class="footer-note">
    See you at the next game! <span class="basketball-emoji"></span>
  </div>
</div>

<%
  // Invalidate the current session
  session.invalidate();

  // Redirect to login page after 2 seconds
  response.setHeader("Refresh", "2; URL=login.jsp");
%>

</body>
</html>