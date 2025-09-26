<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>Airline Registration</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
 <style>
  body {
    background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)),
                url('https://png.pngtree.com/thumb_back/fh260/background/20231002/pngtree-enhanced-travel-experience-book-airline-tickets-online-with-airplane-and-calendar-image_13550192.png') no-repeat center center fixed;
    background-size: cover;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  }

  .card {
    background: rgba(255, 255, 255, 0.95);
    padding: 30px 25px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
    width: 100%;
    max-width: 420px;
  }

  .card h2 {
    text-align: center;
    margin-bottom: 25px;
    font-weight: 700;
    color: #333;
  }

  .form-label {
    font-weight: 500;
  }

  .form-control {
    border-radius: 8px;
  }

  .btn-primary {
    background-color: #2575fc;
    border: none;
    font-weight: bold;
    padding: 10px;
    border-radius: 8px;
  }

  .btn-primary:hover {
    background-color: #1a5ed0;
  }

  .nav-buttons {
    margin-top: 15px;
    text-align: center;
  }

  .nav-buttons a {
    color: #2575fc;
    font-weight: bold;
    text-decoration: none;
  }

  .nav-buttons a:hover {
    text-decoration: underline;
  }

  select.form-control {
    appearance: none;
  }

  select.form-control:focus {
    outline: none;
    box-shadow: none;
  }
</style>
 
</head>
<body>
  <div class="card">
    <h2>Signup</h2>
    <form action="RegisterController" method="post">
      <div class="mb-3">
        <label for="fname" class="form-label">Name:</label>
        <input type="text" class="form-control" id="fname" name="fname" placeholder="Enter Full Name" required>
      </div>
      <div class="mb-3">
        <label for="Email" class="form-label">Email ID:</label>
        <input type="email" class="form-control" id="Email" name="Email" placeholder="Enter Email ID" required>
      </div>
      <div class="mb-3">
        <label for="password" class="form-label">Password:</label>
        <input type="password" class="form-control" id="password" name="password" placeholder="Enter Password" required>
      </div>
      <div class="mb-3">
        <label for="mobile" class="form-label">Mobile No:</label>
        <input type="tel" class="form-control" id="mobile" name="mobile" placeholder="Enter Mobile Number" pattern="[0-9]{10}" required>
      </div>
      <div class="mb-3">
        <label for="Gender" class="form-label">Gender:</label>
        <select name="Gender" id="Gender" class="form-control" required>
          <option value="">Select...</option>
          <option value="Male">Male</option>
          <option value="Female">Female</option>
          <option value="Other">Other</option>
        </select>
      </div>
    
      <div class="d-grid">
        <button type="submit" class="btn btn-primary">Sign up</button>
      </div>
      <div class="nav-buttons">
        <span>Already have an account? </span><a href="signin.jsp">Sign-in</a>
      </div>
    </form>
  </div>
</body>
</html>
    