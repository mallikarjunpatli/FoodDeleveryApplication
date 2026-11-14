<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.util.List"%>
<%@ page import="com.tap.model.Order"%>
<%@ page import="com.tap.model.User"%>
<%@ page import="com.tap.DAO.UserDAO"%>
<%@ page import="com.tap.DAOImpl.UserDAOImpl"%>

<%
    // Admin check
    User admin = (User) session.getAttribute("user");
    if (admin == null || !"admin@gmail.com".equals(admin.getEmail())) {
        response.sendRedirect("login.jsp");
        return;
    }

    // Get orders from request (forwarded from AdminServlet)
    List<Order> orders = (List<Order>) request.getAttribute("orders");

    // DAO to fetch user names
    UserDAO userDAO = new UserDAOImpl();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Orders - Admin Panel</title>
<style>
body {
    font-family: Arial, sans-serif;
    background-color: #f5f5f5;
    margin: 0;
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

/* ===== TABLE ===== */
.container {
    max-width: 1000px;
    margin: 40px auto;
    background-color: #fff;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}

h1 {
    text-align: center;
    margin-bottom: 25px;
    color: #333;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th, td {
    padding: 12px;
    border: 1px solid #ddd;
    text-align: center;
}

th {
    background-color: #ff5722;
    color: #fff;
}

tr:nth-child(even) {
    background-color: #f9f9f9;
}

.action-btn {
    padding: 6px 12px;
    background-color: #ff5722;
    color: #fff;
    border: none;
    border-radius: 4px;
    cursor: pointer;
    text-decoration: none;
}

.action-btn:hover {
    background-color: #e64a19;
}
</style>
</head>
<body>

<header class="topbar">
    <nav class="nav">
        <a href="rest" class="brand">Admin Panel</a>
    </nav>
</header>

<div class="container">
    <h1>All Orders</h1>

    <table>
        <thead>
            <tr>
                <th>Order ID</th>
                <th>User Name</th>
                <th>Restaurant ID</th>
                <th>Total Amount (₹)</th>
                <th>Status</th>
                <th>Payment Method</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (orders != null && !orders.isEmpty()) {
                    for (Order order : orders) {
                        // Get user details safely
                        User user = userDAO.getUserById(order.getUserId());
            %>
            <tr>
                <td><%= order.getOrderId() %></td>
                <td><%= (user != null) ? user.getName() : "Unknown" %></td>
                <td><%= order.getRestaurantId() %></td>
                <td>₹<%= order.getTotalAmount() %></td>
                <td><%= order.getStatus() %></td>
                <td><%= order.getPaymentMethod() %></td>
            </tr>
            <%
                    }
                } else {
            %>
            <tr>
                <td colspan="6">No orders found.</td>
            </tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>

</body>
</html>
