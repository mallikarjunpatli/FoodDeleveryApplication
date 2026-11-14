<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>

<style>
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
    justify-content: space-between;
    align-items: center;
}

.brand {
    font-size: 22px;
    font-weight: bold;
    color: #ff5722;
    text-decoration: none;
}

/* ===== SUCCESS CARD ===== */
.success-container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: calc(100vh - 60px);
}

.success-card {
    background-color: #ffffff;
    padding: 40px;
    width: 420px;
    text-align: center;
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
}

.success-icon {
    font-size: 64px;
    color: #4CAF50;
}

.success-card h1 {
    margin: 15px 0 10px;
    color: #333;
}

.success-card p {
    color: #666;
    margin-bottom: 25px;
}

.btn {
    display: inline-block;
    padding: 10px 18px;
    margin: 6px;
    border-radius: 4px;
    text-decoration: none;
    font-weight: bold;
}

.btn-primary {
    background-color: #ff5722;
    color: #fff;
}

.btn-secondary {
    background-color: #eeeeee;
    color: #333;
}


</style>
</head>

<body>

<!-- NAVBAR -->
<header class="topbar">
    <nav class="nav">
        <a href="rest" class="brand">FoodFleet</a>
        
            <%
    com.tap.model.User loggedUser =
        (com.tap.model.User) session.getAttribute("user");
%>

<% if (loggedUser != null && "admin@gmail.com".equals(loggedUser.getEmail())) { %>
    <a href="admin" class="admin-link">Admin Panel</a>
<% } %>
        
    </nav>
</header>



<!-- SUCCESS MESSAGE -->
<div class="success-container">
    <div class="success-card">
        <div class="success-icon">✅</div>
        <h1>Order Placed Successfully!</h1>
        <p>
            Thank you for ordering with <b>FoodFleet</b>.<br>
            Your delicious food is on the way 🍽️
        </p>

        <a href="rest" class="btn btn-primary">Order More Food</a>
        <a href="viewOrders" class="btn btn-secondary">View Orders</a>
    </div>
</div>

</body>
</html>
