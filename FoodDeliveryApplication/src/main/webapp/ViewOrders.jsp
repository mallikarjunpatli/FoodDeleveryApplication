<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.tap.model.Order" %>

<!DOCTYPE html>
<html>
<head>
<title>My Orders</title>
<style>
body {
    font-family: Arial;
    background: #f5f5f5;
}
.container {
    width: 80%;
    margin: auto;
}
.order {
    background: #fff;
    padding: 15px;
    margin-bottom: 15px;
    border-radius: 6px;
    box-shadow: 0 2px 6px rgba(0,0,0,0.1);
}
</style>
</head>
<body>

<div class="container">
    <h2>My Orders</h2>

<%
List<Order> orders = (List<Order>) request.getAttribute("orders");

if (orders == null || orders.isEmpty()) {
%>
    <p>No orders found.</p>
<%
} else {
    for (Order o : orders) {
%>
    <div class="order">
        <p><b>Order ID:</b> <%= o.getOrderId() %></p>
        <p><b>Total:</b> ₹<%= o.getTotalAmount() %></p>
        <p><b>Status:</b> <%= o.getStatus() %></p>
        <p><b>Payment:</b> <%= o.getPaymentMethod() %></p>
    </div>
<%
    }
}
%>
</div>

</body>
</html>
