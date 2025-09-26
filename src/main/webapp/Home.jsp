<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Airline Reservation System</title>
<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
}

body {
	background-color: #f4f4f4;
	color: #333;
}

header.top-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	background-color: #004080;
	padding: 10px 40px;
	box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
}

.logo {
	height: 60px;
}

.navbar {
	display: flex;
	gap: 20px;
}

.navbar a {
	color: white;
	text-decoration: none;
	font-weight: bold;
	background-color: #0066cc;
	padding: 8px 14px;
	border-radius: 25px;
	transition: background 0.3s;
}

.navbar a:hover {
	background-color: #003d66;
}

.hero {
	position: relative;
	text-align: center;
}

.hero-img {
	width: 100%;
	height: auto; /* Adjust height dynamically */
	display: block;
}

.hero h1 {
	position: absolute;
	top: 50%;
	left: 50%;
	transform: translate(-50%, -50%);
	color: white;
	background: rgba(0, 0, 0, 0.5);
	padding: 10px 20px;
	border-radius: 10px;
	font-size: 2rem;
}

.about {
	padding: 50px 20px;
	background-color: #fff;
}

.about h2 {
	text-align: center;
	font-size: 2rem;
	margin-bottom: 30px;
}

.about-content {
	display: flex;
	gap: 40px;
	justify-content: center;
	align-items: center;
	flex-wrap: wrap;
}

.about-img {
	width: 300px;
	border-radius: 10px;
}

.about-text {
	max-width: 600px;
}

.learn-more {
	display: inline-block;
	margin-top: 10px;
	color: #004080;
	text-decoration: underline;
}

.reviews, .contact, footer {
	padding: 40px 20px;
	background-color: #f0f8ff;
}

.reviews h2, .contact h2 {
	text-align: center;
	margin-bottom: 20px;
}

.review-card {
	background: #fff;
	padding: 15px;
	margin: 10px auto;
	max-width: 600px;
	border-radius: 8px;
	box-shadow: 0 2px 6px rgba(0, 0, 0, 0.1);
}

.contact form {
	max-width: 600px;
	margin: auto;
	display: flex;
	flex-direction: column;
	gap: 15px;
}

.contact input, .contact textarea {
	padding: 10px;
	border: 1px solid #ccc;
	border-radius: 5px;
}

.contact button {
	background-color: #004080;
	color: white;
	padding: 10px;
	border: none;
	border-radius: 5px;
	cursor: pointer;
}

footer {
	text-align: center;
	background-color: #004080;
	color: white;
}
</style>
</head>
<body>
	<header class="top-header">
		<img
			src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQoeloMrxhp3x0coTS_RWfXUJw5PAdQRNrjpA&s"
			alt="Airlines Logo" class="logo">
		<nav class="navbar">
			<a href="#home">Home</a> <a href="#about">About</a> <a
				href="#reviews">Reviews</a> <a href="#contact">Contact</a> <a
				href="signup.jsp">Signup</a> <a href="signin.jsp">Signin</a>
		</nav>

	</header>

	<section class="hero" id="home">
		<img src="https://media.licdn.com/dms/image/v2/D5612AQE4PE4dXwB4RA/article-cover_image-shrink_600_2000/article-cover_image-shrink_600_2000/0/1693329599990?e=2147483647&v=beta&t=5ad4DVlXcT9FA1RXhoB24NUwLQWKaAEVS2ZMv8YQgE4"
			alt="Airplane flying" class="hero-img">

	</section>

	<section class="about" id="about">
		<h2>About Us</h2>
		<div class="about-content">
			<img
				src="https://www.travelomatix.com/china/wp-content/uploads/2024/02/Airline-CRS-7-847x1024.png"
				alt="System Diagram" class="about-img">
			<div class="about-text">
				<p>
					<strong>Welcome to our Airline Reservation System.</strong> We
					provide easy, secure, and efficient flight booking solutions. Our
					platform allows you to browse and reserve both domestic and
					international flights, with real-time updates and seamless customer
					support.
				</p>
				<a href="https://en.wikipedia.org/wiki/Airline_reservation_system"
					target="_blank" class="learn-more">Click here to learn more
					about airline reservation systems.</a>
			</div>
		</div>
	</section>

	<section class="reviews" id="reviews">
		<h2>Customer Reviews</h2>
		<div class="review-card">
			<p>
				<strong>Usha:</strong> Excellent booking experience. Very fast
				and reliable!
			</p>
		</div>
		<div class="review-card">
			<p>
				<strong>Sree:</strong> Great UI and real-time support helped me
				book an urgent flight easily.
			</p>
		</div>
	</section>

	<section class="contact" id="contact">
		<h2>Contact Us</h2>
		<form>
			<input type="text" placeholder="Your Name" required> <input
				type="email" placeholder="Your Email" required>
			<textarea placeholder="Your Message" rows="5" required></textarea>
			<button type="submit">Send Message</button>
		</form>
	</section>

	<footer>
		<p>&copy; 2025 Airline Reservation System. All rights reserved.</p>
	</footer>
</body>
</html>
    