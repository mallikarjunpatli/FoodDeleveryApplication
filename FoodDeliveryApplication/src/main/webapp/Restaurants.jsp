<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tap.model.Restaurant"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Restaurants</title>

<style>
/* ===== PAGE ===== */
body {
	margin: 0;
	font-family: Arial, sans-serif;
	background-color: #f5f5f5;
}

/* ===== NAVBAR ===== */
.topbar {
	background-color: #ffffff;
	box-shadow: 0 2px 6px rgba(0,0,0,0.1);
	padding: 10px 20px;
}

.nav {
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.brand {
	display: flex;
	align-items: center;
	text-decoration: none;
	font-size: 22px;
	font-weight: bold;
	color: #333;
}

.logo {
	width: 32px;
	height: 32px;
	background-color: #ff5722;
	border-radius: 50%;
	margin-right: 8px;
}

.navlinks {
	display: flex;
	align-items: center;
	gap: 16px;
}

.navlinks a {
	text-decoration: none;
	color: #333;
	font-weight: 500;
}

.navlinks a.active {
	color: #ff5722;
}

.actions {
	display: flex;
	align-items: center;
	gap: 10px;
}

.search input {
	padding: 6px 8px;
	border: 1px solid #ccc;
	border-radius: 4px;
}

.btn.primary {
	background-color: #ff5722;
	color: #fff;
	padding: 8px 14px;
	border-radius: 4px;
	text-decoration: none;
	font-weight: 500;
}

/* ===== GRID FIX ===== */
.container {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
	gap: 20px;
	padding: 20px;
}

/* ===== CARD ===== */
.card {
	background: #ffffff;
	border-radius: 10px;
	overflow: hidden;
	box-shadow: 0 4px 10px rgba(0,0,0,0.12);
	display: flex;
	flex-direction: column;
	height: 100%;
	text-decoration: none;
	color: inherit;
}

.card img {
	width: 100%;
	height: 160px;
	object-fit: cover;
}

.card-content {
	padding: 12px;
	flex-grow: 1;
}

.card-content h3 {
	margin: 0 0 6px 0;
}

.rating {
	color: #ff9900;
	font-weight: bold;
	margin-right: 10px;
}

.desc, .location {
	font-size: 0.9em;
	color: #555;
}
</style>
</head>

<body>

<header class="topbar">
	<nav class="nav">
		<a class="brand" href="#">
			<span class="logo"></span>
			<span>Food Delevery App</span>
		</a>

		<div class="navlinks">
			<a class="active" href="rest">Home</a>
			<a href="login.jsp">Login</a>
			<a href="Cart.jsp">Cart</a>
			<a href="#">Profile</a>
		</div>

		<div class="actions">
			<div class="search">
				<input type="search" placeholder="Search: biryani, sushi, indiranagar..." />
			</div>
			<a class="btn primary" href="#">Order Now</a>
		</div>
	</nav>
</header>

<div class="container">
<%
List<com.tap.model.Restaurant> restaurants =
    (List<com.tap.model.Restaurant>) request.getAttribute("restaurants");

for (com.tap.model.Restaurant r : restaurants) {
%>

<a href="menu?restaurantId=<%= r.getRestaurantId() %>" style="text-decoration:none;">
	<div class="card">
		<img src="<%=request.getContextPath()%>/uploads/<%= r.getImagePath() %>"
		     alt="<%= r.getName() %>">

		<div class="card-content">
			<h3><%= r.getName() %></h3>

			<span class="rating">★ <%= r.getRating() %></span>
			<span><%= r.getDeliveryTime() %> mins</span>

			<div class="desc"><%= r.getCuisineType() %></div>
			<div class="location"><%= r.getAddress() %></div>
		</div>
	</div>
</a>

<%
}
%>

<%
if (session.getAttribute("cart") != null) {
%>
    <form action="checkout.jsp" method="post">
        <input type="submit"
               value="Proceed to Checkout"
               class="btn proceed-to-checkout-btn">
    </form>
<%
}
%>
</div>

</body>
</html>
