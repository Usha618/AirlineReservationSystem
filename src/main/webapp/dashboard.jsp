<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
    String userEmail = (String) session.getAttribute("userEmail");
    String userfname = (String) session.getAttribute("userfname");
    if (userEmail == null) {
        response.sendRedirect("signin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
    <style>
        body {
            font-family: Arial, sans-serif;
            padding: 20px;
            background: #f5f5f5;
        }
        h2 {
            text-align: center;
        }
        .dashboard-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 20px;
            margin-top: 40px;
        }
        .card {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 4px 8px rgba(0,0,0,0.1);
            text-align: center;
            transition: 0.3s;
        }
        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.2);
        }
        .card a {
            display: inline-block;
            margin-top: 15px;
            padding: 10px 15px;
            background: #007BFF;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }
        .card a:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>

   <h2>Welcome, <%= userfname %>!</h2>

    <div class="dashboard-grid">
        <!-- Search Flights Card -->
        <div class="card">
            <h3>Search Flights</h3>
            <p>Find flights by source, destination, and date.</p>
            <a href="searchFlights.jsp">Go to Search</a>
        </div>

        <!-- Book Tickets Card -->
        <div class="card">
            <h3>Book Tickets</h3>
            <p>Book your desired flight quickly.</p>
            <a href="searchFlights.jsp">Book Now</a>
        </div>

        <!-- View Booking History Card -->
        <div class="card">
            <h3>Booking History</h3>
            <p>See your previous and upcoming bookings.</p>
            <a href="viewBookings.jsp">View History</a>
        </div>

        <!-- Cancel Booking Card -->
        <div class="card">
            <h3>Cancel Booking</h3>
            <p>Cancel an active flight reservation.</p>
            <a href="cancelBooking.jsp">Cancel Ticket</a>
        </div>
    </div>

    <br><br>
    <div style="text-align:center;">
        <a href="logout.jsp" style="color:red;">Logout</a>
    </div>
</body>
</html>
