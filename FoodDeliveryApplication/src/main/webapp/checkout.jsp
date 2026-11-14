<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="com.tap.model.User" %>
    
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Checkout</title>

    <style>
        /* ===== NAVBAR (ADDED ONLY) ===== */
        .navbar {
            background: #ffffff;
            padding: 14px 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 3px 8px rgba(0,0,0,0.08);
        }

        .navbar .logo {
            font-size: 22px;
            font-weight: bold;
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

        /* Existing style (unchanged) */
        h2 {
            font-size: 24px;
        }

        /* Added CSS (existing from you) */
        body {
            margin: 0;
            padding: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f8;
        }

        .container {
            width: 420px;
            margin: 60px auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 8px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
            color: #333;
        }

        textarea {
            width: 100%;
            height: 90px;
            margin-top: 6px;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            resize: none;
            font-size: 14px;
        }

        select {
            width: 100%;
            margin-top: 6px;
            padding: 10px;
            border-radius: 5px;
            border: 1px solid #ccc;
            font-size: 14px;
        }

        input[type="submit"] {
            width: 100%;
            margin-top: 20px;
            padding: 12px;
            border: none;
            border-radius: 5px;
            background-color: #28a745;
            color: white;
            font-size: 16px;
            cursor: pointer;
        }

        input[type="submit"]:hover {
            background-color: #218838;
        }
    </style>
</head>

<body>

<!-- ===== NAVBAR (ADDED) ===== -->
<div class="navbar">
    <div class="logo">FoodApp</div>
    <div class="nav-links">
        <a href="<%= request.getContextPath() %>/rest">Restaurants</a>
        <a href="<%= request.getContextPath() %>/Carts">Cart</a>
        <a href="<%= request.getContextPath() %>/orders">Orders</a>

        <a href="<%= request.getContextPath() %>/logout"
           style="color:red; font-weight:bold;">
            Logout
        </a>
    </div>
</div>

             </div>
</div>




<div class="container">
    <h2>Checkout</h2>

    <form action="checkout" method="post">

        <label for="address">Delivery Address:</label>
        <textarea id="address" name="address" required></textarea>

        <label for="paymentMethod">Payment Method:</label>
        <select name="paymentMethod" id="paymentMethod" required>
            <option value="Credit Card">Credit Card</option>
            <option value="Debit Card">Debit Card</option>
            <option value="Cash on Delivery">Cash on Delivery</option>
        </select>

        <input type="submit" value="Place Order">

    </form>
</div>

</body>
</html>
