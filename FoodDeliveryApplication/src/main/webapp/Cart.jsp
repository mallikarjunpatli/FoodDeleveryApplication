<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.*"%>
<%@ page import="com.tap.model.Cart"%>
<%@ page import="com.tap.model.CartItem"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Your Cart</title>
<link rel="stylesheet" href="css/cart.css">
<style>/* ===== NAVBAR ===== */
.topbar {
    background-color: #ffffff;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
    padding: 10px 20px;
    margin-bottom: 20px;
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

.cart {
    position: relative;
}

.badge {
    background-color: #ff5722;
    color: #fff;
    font-size: 12px;
    padding: 2px 6px;
    border-radius: 10px;
    margin-left: 4px;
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

/* ===== CART PAGE ===== */
body {
    font-family: Arial, sans-serif;
    background-color: #f5f5f5;
    margin: 0;
}

h1 {
    text-align: center;
    margin-bottom: 20px;
}

.cart-container {
    max-width: 800px;
    margin: auto;
}

.cart-item {
    background-color: #ffffff;
    display: flex;
    justify-content: space-between;
    padding: 16px;
    margin-bottom: 12px;
    border-radius: 6px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
}

.cart-item-details h3 {
    margin: 0 0 6px 0;
}

.cart-item-details p {
    margin: 4px 0;
    color: #555;
}

.quantity-controls {
    display: flex;
    align-items: center;
    gap: 10px;
}

.quantity-controls p {
    margin: 0;
    font-weight: bold;
}

.quantity-btn {
    padding: 6px 10px;
    border: none;
    background-color: #ff5722;
    color: #fff;
    border-radius: 4px;
    cursor: pointer;
}

.quantity-btn:disabled {
    background-color: #ccc;
    cursor: not-allowed;
}

.add-more-items {
    text-align: center;
    margin-top: 20px;
}

.add-more-items a {
    text-decoration: none;
    color: #ff5722;
    font-weight: bold;
}
</style>
</head>
<body>
<!-- NAVBAR -->
<header class="topbar">
    <nav class="nav" aria-label="Main navigation">
        <a class="brand" href="#">
            <span class="logo" aria-hidden="true"></span>
            <span>FoodFleet</span>
        </a>

        <div class="navlinks">
            <a class="active" href="rest">Home</a>
            <a href="login.jsp">Login</a>
            <a class="cart" href="rest">
                Cart
                
            </a>
            <a href="#">Profile</a>
        </div>

        <div class="actions">
            <div class="search" aria-label="Search">
                <span style="opacity:85%; font-weight:900;">🔍</span>
                <input type="search" placeholder="Search: biryani, sushi, indirangar..." />
            </div>
            <a class="btn primary" href="#">Order Now</a>
        </div>
    </nav>
</header>


	<h1>Your Cart</h1>

<div class="cart-container">
<%
Cart cart = (Cart) session.getAttribute("cart");
Integer restaurantId = (Integer) session.getAttribute("oldRestaurantId");
%>

<div class="cart-container">
<%
System.out.println(cart);
if (cart != null && !cart.getItems().isEmpty()) {
    	for (CartItem item : cart.getItems()) {

%>
    <div class="cart-item">
        <div class="cart-item-details">
            <h3><%= item.getName() %></h3>
            <p>Price: ₹<%= item.getPrice() %></p>
            <p>Total: ₹<%= item.getTotalPrice() %></p>
            
            
        </div>
       <div class="add-more-items">
    <a href="menu?restaurantId=<%= session.getAttribute("oldRestaurantId") %>"
       class="btn add-more-items-btn">
        Add More Items
    </a>
</div>


        <div class="quantity-controls">
            <!-- INCREASE -->
            <!-- INCREASE -->
<form action="Carts" method="get">
    <input type="hidden" name="action" value="update">
    <input type="hidden" name="itemId" value="<%= item.getMenuId()  %>">
    <input type="hidden" name="restaurantId" value="<%=restaurantId %>">
    <input type="hidden" name="quantity" value="<%= item.getQuantity() + 1 %>">
    <button type="submit" class="quantity-btn">+</button>
</form>

<p><%= item.getQuantity() %></p>

<!-- DECREASE -->
<form action="Carts" method="get">
    <input type="hidden" name="action" value="update">
    <input type="hidden" name="itemId" value="<%= item.getMenuId()  %>">
    <input type="hidden" name="restaurantId" value="<%=restaurantId %>">
    <input type="hidden" name="quantity" value="<%= item.getQuantity() - 1 %>">
    <button type="submit" class="quantity-btn"
        <%= item.getQuantity() == 1 ? "disabled" : "" %>>
        -
    </button>
</form>
<form action="Carts" >
    <input type="hidden" name="itemId" value="<%= item.getMenuId()  %>">
    <input type="hidden" name="restaurantId" value="<%= restaurantId %>">
    <input type="hidden" name="action" value="remove">
    <button class="remove-btn">Remove</button>
</form>

        </div>
    </div>
<%
    }
} else {
%>
    <p style="text-align:center; color:#757575;">Your cart is empty.</p>
    <div class="add-more-items">
        <a href="rest">Add Items</a>
    </div>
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
