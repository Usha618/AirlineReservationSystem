<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Login Page</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
  <style>
    body {
      background: linear-gradient(rgba(0, 0, 0, 0.4), rgba(0, 0, 0, 0.4)), 
                  url('https://www.aryaaviation.com/assets/images/4.jpg') no-repeat center center fixed;
      background-size: cover;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    .container {
      background-color: rgba(255, 255, 255, 0.95);
      padding: 40px 30px;
      border-radius: 15px;
      box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
      max-width: 500px;
      width: 100%;
    }

    h2 {
      margin-bottom: 30px;
      font-weight: bold;
      color: #333;
    }

    .btn-primary {
      background-color: #2575fc;
      border: none;
      font-weight: bold;
    }

    .btn-primary:hover {
      background-color: #1a5ed0;
    }

    .nav-buttons {
      margin-top: 20px;
      text-align: center;
    }

    .nav-buttons a {
      text-decoration: none;
      color: #2575fc;
      font-weight: bold;
    }

    .nav-buttons a:hover {
      text-decoration: underline;
    }
  </style>
</head>
<body>
  <div class="container">
    <h2 class="text-center">Sign In</h2>
    <form action="LoginController" method="post">
      <div class="mb-3">
        <label for="Email" class="form-label">Email ID:</label>
        <input type="email" name="email" class="form-control" id="Email" placeholder="Enter Email ID" required />
      </div>
      <div class="mb-3">
        <label for="password" class="form-label">Password:</label>
        <input type="password" name="password" class="form-control" id="password" placeholder="Enter Password" required />
      </div>
      <div class="d-grid">
        <button type="submit" class="btn btn-primary">Login</button>
      </div>
      <div class="nav-buttons mt-3">
        <span>Don't have an account?</span>
        <a href="signup.jsp">Sign up</a>
      </div>
    </form>
  </div>
</body>
</html>
    