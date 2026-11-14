<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.tap.model.Menu"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Menu</title>

<style>
/* ===== NAVBAR (ADDED ONLY) ===== */
.navbar {
    background: #ffffff;
    padding: 14px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 3px 8px rgba(0,0,0,0.08);
    margin-bottom: 20px;
}

.navbar .logo {
    font-size: 22px;
    font-weight: 700;
    color: #fc8019;
}

.navbar .nav-links a {
    margin-left: 20px;
    text-decoration: none;
    font-weight: 600;
    color: #333;
}

.navbar .nav-links a:hover {
    color: #fc8019;
}

/* ===== EXISTING STYLES (UNCHANGED) ===== */
body {
    font-family: "Segoe UI", Arial, sans-serif;
    background: #f2f2f2;
    margin: 0;
    padding: 20px;
}

/* GRID – tighter */
.menu-container {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
    gap: 18px;
}

/* CARD – compact */
.card {
    background: #fff;
    border-radius: 14px;
    overflow: hidden;
    box-shadow: 0 6px 16px rgba(0,0,0,0.08);
    transition: transform 0.2s ease;
}

.card:hover {
    transform: translateY(-4px);
}

/* IMAGE – smaller height */
.card-img img {
    width: 100%;
    height: 160px;
    object-fit: cover;
}

/* OFFER */
.offer-badge {
    position: absolute;
    bottom: 8px;
    left: 8px;
    background: rgba(0,0,0,0.75);
    color: #fff;
    padding: 4px 8px;
    border-radius: 6px;
    font-size: 12px;
    font-weight: 600;
}

/* CONTENT – less padding */
.card-content {
    padding: 10px 12px;
}

/* TEXT – smaller */
.item-name {
    font-size: 16px;
    font-weight: 700;
    margin-bottom: 4px;
}

/* 2-line description */
.desc {
    color: #686b78;
    font-size: 13px;
    line-height: 1.3;
    height: 34px;
    overflow: hidden;
}

/* META */
.meta {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 6px;
}

.price {
    font-weight: 700;
    font-size: 15px;
}

.rating {
    background: #48c479;
    color: #fff;
    font-size: 12px;
    padding: 3px 5px;
    border-radius: 5px;
}

/* BUTTON – slimmer */
.add-cart-btn {
    width: 100%;
    border: none;
    background: #fc8019;
    color: #fff;
    font-weight: 700;
    padding: 9px;
    font-size: 14px;
    cursor: pointer;
}

.add-cart-btn:hover {
    background: #e56b0f;
}
</style>
</head>

<body>

<!-- ===== NAVBAR (ADDED) ===== -->
<div class="navbar">
    <div class="logo">FoodApp</div>
    <div class="nav-links">
        <a href="rest">Restaurants</a>
        <a href="Cart.jsp">Cart</a>
        <a href="orders.jsp">Orders</a>
        <a href="logout">Logout</a>
    </div>
</div>

<div class="menu-container">

<%
List<Menu> allMenusByRestaurant =
        (List<Menu>) request.getAttribute("allMenusByRestaurant");

if (allMenusByRestaurant != null && !allMenusByRestaurant.isEmpty()) {
    for (Menu m : allMenusByRestaurant) {
%>

    <div class="card">
        <div class="card-img" style="position:relative;">
            <img src="<%=request.getContextPath()%>/uploads/<%=m.getImageUrl()%>"
                 alt="<%=m.getItemName()%>">
            <div class="offer-badge">50% OFF</div>
        </div>

        <div class="card-content">
            <div class="item-name"><%=m.getItemName()%></div>
            <div class="desc"><%=m.getDescription()%></div>

            <div class="meta">
                <div class="price">₹<%=m.getPrice()%></div>
                <div class="rating">4.5 ★</div>
            </div>
        </div>

        <form action="Carts" method="get">
            <input type="hidden" name="itemId" value="<%= m.getMenuId() %>">
            <input type="hidden" name="restaurantId" value="<%= m.getRestId() %>">
            <input type="hidden" name="quantity" value="1">
            <input type="hidden" name="action" value="add">
            <button type="submit" class="add-cart-btn">ADD</button>
        </form>
    </div>

<%
    }
} else {
%>
    <h3>No menu items available</h3>
<%
}
%>

</div>

</body>
</html>
