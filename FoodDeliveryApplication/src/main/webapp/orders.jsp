<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.tap.model.Order" %>

<%
    // Get orders from request attribute (set by ViewOrdersServlet)
    List<Order> orders = (List<Order>) request.getAttribute("orders");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>My Orders</title>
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

/* ===== ORDERS ===== */
.container {
    max-width: 900px;
    margin: 30px auto;
}

.order-card {
    background-color: #fff;
    padding: 20px;
    margin-bottom: 15px;
    border-radius: 6px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
}

.order-card h3 {
    margin: 0 0 10px 0;
    color: #ff5722;
}

.order-card p {
    margin: 4px 0;
    color: #555;
}

.btn {
    display: inline-block;
    padding: 8px 14px;
    margin-top: 10px;
    border-radius: 4px;
    text-decoration: none;
    font-weight: bold;
    background-color: #ff5722;
    color: #fff;
}
</style>
</head>
<body>

<!-- NAVBAR -->
<header class="topbar">
    <nav class="nav">
        <a href="rest" class="brand">FoodFleet</a>
    </nav>
</header>

<div class="container">
    <h1>My Orders</h1>

<%
if (orders == null || orders.isEmpty()) {
	System.out.println(orders);
%>
    <p>You have no orders yet.</p>
<%
} else {
    for (Order o : orders) {
%>
    <div class="order-card">
        <h3>Order #<%= o.getOrderId() %></h3>
        <p><b>Total Amount:</b> ₹<%= o.getTotalAmount() %></p>
        <p><b>Status:</b> <%= o.getStatus() %></p>
        <p><b>Payment Method:</b> <%= o.getPaymentMethod() %></p>
        <p><b>Restaurant ID:</b> <%= o.getRestaurantId() %></p>
    </div>
<%
    }
}
%>

    <a href="rest" class="btn">Order More Food</a>
</div>

</body>
</html>
