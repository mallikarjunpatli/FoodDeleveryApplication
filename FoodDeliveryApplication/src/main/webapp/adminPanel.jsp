<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="com.tap.model.User" %>
<%
    User admin = (User) session.getAttribute("user");

    if (admin == null || !"admin@gmail.com".equals(admin.getEmail())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Panel</title>
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f5f5f5;
    margin: 0;
}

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

/* Admin Dashboard */
.admin-container {
    max-width: 600px;
    margin: 50px auto;
    text-align: center;
}

.admin-container h1 {
    color: #333;
}

.admin-container a {
    display: inline-block;
    margin: 20px;
    padding: 12px 25px;
    background-color: #ff5722;
    color: #fff;
    text-decoration: none;
    font-weight: bold;
    border-radius: 6px;
    transition: 0.2s;
}

.admin-container a:hover {
    background-color: #e64a19;
}
</style>
</head>
<body>

<header class="topbar">
    <nav class="nav">
        <a href="rest" class="brand">FoodFleet</a>
    </nav>
</header>

<div class="admin-container">
    <h1>Welcome, Admin 👑</h1>
    <a href="admin/users">View Users</a>
    <a href="adminOrders.jsp">View Orders</a>
</div>

</body>
</html>
