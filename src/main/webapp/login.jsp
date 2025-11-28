<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Basketball Team Management - Login</title>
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
      width: 600px;
      height: 600px;
      background: radial-gradient(circle, rgba(255, 107, 53, 0.12) 0%, transparent 70%);
      border-radius: 50%;
      top: -200px;
      left: -200px;
      animation: pulse 6s ease-in-out infinite;
    }

    body::after {
      content: '';
      position: absolute;
      width: 500px;
      height: 500px;
      background: radial-gradient(circle, rgba(247, 147, 30, 0.08) 0%, transparent 70%);
      border-radius: 50%;
      bottom: -150px;
      right: -150px;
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

    .container {
      background: linear-gradient(135deg, #1a2347 0%, #141b3d 100%);
      border-radius: 24px;
      box-shadow: 0 25px 70px rgba(0, 0, 0, 0.6);
      padding: 45px;
      max-width: 480px;
      width: 100%;
      animation: slideIn 0.6s ease-out;
      position: relative;
      z-index: 1;
      border: 1px solid rgba(255, 255, 255, 0.1);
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

    .header {
      text-align: center;
      margin-bottom: 35px;
    }

    .basketball-icon {
      font-size: 64px;
      margin-bottom: 15px;
      display: inline-block;
      animation: spin 3s ease-in-out infinite;
      filter: drop-shadow(0 0 25px rgba(255, 107, 53, 0.6));
    }

    @keyframes spin {
      0%, 100% {
        transform: rotate(0deg);
      }
      25% {
        transform: rotate(-10deg);
      }
      75% {
        transform: rotate(10deg);
      }
    }

    .header h2 {
      color: #fff;
      font-size: 32px;
      margin-bottom: 8px;
      font-weight: 800;
      letter-spacing: 0.5px;
    }

    .header p {
      color: #8b92b8;
      font-size: 15px;
      font-weight: 500;
    }

    .welcome-text {
      text-align: center;
      color: #8b92b8;
      margin-bottom: 35px;
      font-size: 15px;
      font-weight: 500;
    }

    .form-group {
      margin-bottom: 24px;
      position: relative;
    }

    label {
      display: block;
      color: #fff;
      font-weight: 600;
      margin-bottom: 10px;
      font-size: 14px;
      letter-spacing: 0.3px;
    }

    .input-wrapper {
      position: relative;
    }

    .input-icon {
      position: absolute;
      left: 18px;
      top: 50%;
      transform: translateY(-50%);
      font-size: 20px;
      z-index: 1;
      filter: grayscale(50%);
    }

    input[type="text"],
    input[type="password"] {
      width: 100%;
      padding: 15px 20px 15px 52px;
      border: 2px solid rgba(255, 255, 255, 0.1);
      border-radius: 12px;
      font-size: 15px;
      transition: all 0.3s ease;
      background: rgba(255, 255, 255, 0.05);
      color: #fff;
      font-weight: 500;
    }

    input::placeholder {
      color: #5a607f;
    }

    input:focus {
      outline: none;
      border-color: #ff6b35;
      box-shadow: 0 0 0 4px rgba(255, 107, 53, 0.15);
      background: rgba(255, 255, 255, 0.08);
    }

    input:focus + .input-icon {
      filter: grayscale(0%);
    }

    .forgot-password {
      text-align: right;
      margin-top: 10px;
    }

    .forgot-password a {
      color: #ff6b35;
      text-decoration: none;
      font-size: 13px;
      font-weight: 600;
      transition: all 0.3s ease;
    }

    .forgot-password a:hover {
      color: #f7931e;
      text-decoration: underline;
    }

    .remember-me {
      display: flex;
      align-items: center;
      gap: 10px;
      margin-top: 20px;
      font-size: 14px;
      color: #8b92b8;
    }

    .remember-me input[type="checkbox"] {
      width: 18px;
      height: 18px;
      cursor: pointer;
      accent-color: #ff6b35;
    }

    .remember-me label {
      margin: 0;
      font-weight: 500;
      cursor: pointer;
      color: #8b92b8;
    }

    .buttons {
      display: flex;
      gap: 15px;
      margin-top: 35px;
    }

    input[type="submit"],
    input[type="reset"] {
      flex: 1;
      padding: 16px 25px;
      border: none;
      border-radius: 12px;
      font-size: 16px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s ease;
      letter-spacing: 0.5px;
      text-transform: uppercase;
    }

    input[type="submit"] {
      background: linear-gradient(135deg, #ff6b35 0%, #f7931e 100%);
      color: #fff;
      box-shadow: 0 5px 20px rgba(255, 107, 53, 0.35);
    }

    input[type="submit"]:hover {
      transform: translateY(-3px);
      box-shadow: 0 10px 30px rgba(255, 107, 53, 0.5);
    }

    input[type="submit"]:active {
      transform: translateY(-1px);
    }

    input[type="reset"] {
      background: rgba(255, 255, 255, 0.05);
      color: #8b92b8;
      border: 2px solid rgba(255, 255, 255, 0.1);
    }

    input[type="reset"]:hover {
      background: rgba(255, 255, 255, 0.1);
      color: #fff;
      border-color: rgba(255, 255, 255, 0.2);
    }

    .divider {
      display: flex;
      align-items: center;
      margin: 30px 0;
      color: #5a607f;
      font-size: 13px;
      font-weight: 600;
      letter-spacing: 1px;
    }

    .divider::before,
    .divider::after {
      content: '';
      flex: 1;
      height: 1px;
      background: rgba(255, 255, 255, 0.1);
    }

    .divider::before {
      margin-right: 15px;
    }

    .divider::after {
      margin-left: 15px;
    }

    .signup-section {
      text-align: center;
      padding-top: 25px;
      border-top: 1px solid rgba(255, 255, 255, 0.1);
    }

    .signup-section p {
      color: #8b92b8;
      font-size: 14px;
      margin-bottom: 12px;
      font-weight: 500;
    }

    .signup-section a {
      color: #ff6b35;
      text-decoration: none;
      font-weight: 700;
      font-size: 15px;
      transition: all 0.3s ease;
      display: inline-flex;
      align-items: center;
      gap: 8px;
    }

    .signup-section a::after {
      content: '→';
      transition: transform 0.3s ease;
    }

    .signup-section a:hover {
      color: #f7931e;
      transform: translateX(5px);
    }

    .signup-section a:hover::after {
      transform: translateX(5px);
    }

    /* Responsive */
    @media (max-width: 600px) {
      .container {
        padding: 35px 25px;
      }

      .header h2 {
        font-size: 28px;
      }

      .basketball-icon {
        font-size: 56px;
      }

      .buttons {
        flex-direction: column;
      }

      input[type="submit"],
      input[type="reset"] {
        width: 100%;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <div class="basketball-icon"></div>
      <h2>Player Login</h2>
      <p>Basketball Team Management System</p>
    </div>

    <div class="welcome-text">
      Welcome back! Please login to your account
    </div>

    <form name="f1" method="post" action="logins.jsp">
      <div class="form-group">
        <label for="mobile">Mobile Number</label>
        <div class="input-wrapper">
          <input type="text" id="mobile" name="t1" placeholder="Enter your mobile number" pattern="[0-9]{10}" required>
          <span class="input-icon"></span>
        </div>
      </div>

      <div class="form-group">
        <label for="password">Password</label>
        <div class="input-wrapper">
          <input type="password" id="password" name="t2" placeholder="Enter your password" required>
          <span class="input-icon"></span>
        </div>
        <div class="forgot-password">
          <a href="forgot-password.jsp">Forgot Password?</a>
        </div>
      </div>

      <div class="remember-me">
        <input type="checkbox" id="remember" name="remember">
        <label for="remember">Remember me</label>
      </div>

      <div class="buttons">
        <input type="submit" value="Login">
        <input type="reset" value="Clear">
      </div>
    </form>

    <div class="divider">OR</div>

    <div class="signup-section">
      <p>Don't have an account?</p>
      <a href="index.jsp">Register as New Player</a>
    </div>
  </div>
</body>
</html>