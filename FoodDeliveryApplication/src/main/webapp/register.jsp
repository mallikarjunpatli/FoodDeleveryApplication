<%@ page language="java" contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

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

.brand {
    font-size: 22px;
    font-weight: bold;
    color: #ff5722;
    text-decoration: none;
}

/* ===== FORM ===== */
.container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: calc(100vh - 60px);
}

.card {
    background-color: #fff;
    padding: 30px;
    width: 360px;
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
}

.card h2 {
    text-align: center;
    margin-bottom: 20px;
}

.input-group {
    margin-bottom: 15px;
}

.input-group label {
    display: block;
    margin-bottom: 5px;
    font-weight: bold;
}

.input-group input {
    width: 100%;
    padding: 8px;
    border: 1px solid #ccc;
    border-radius: 4px;
}

.btn {
    width: 100%;
    padding: 10px;
    border: none;
    background-color: #ff5722;
    color: #fff;
    font-weight: bold;
    border-radius: 4px;
    cursor: pointer;
}

.btn:hover {
    opacity: 0.9;
}

.link {
    text-align: center;
    margin-top: 15px;
}

.link a {
    text-decoration: none;
    color: #ff5722;
    font-weight: bold;
}

.error {
    color: red;
    text-align: center;
    margin-bottom: 10px;
}
</style>
</head>

<body>

<!-- NAVBAR -->
<header class="topbar">
    <a href="rest" class="brand">FoodFleet</a>
</header>

<div class="container">
    <div class="card">
        <h2>Create Account</h2>

        <% if (request.getParameter("error") != null) { %>
            <p class="error">Email already exists!</p>
        <% } %>

        <form action="register" method="post">

            <div class="input-group">
                <label>Name</label>
                <input type="text" name="name" required>
            </div>

            <div class="input-group">
                <label>Email</label>
                <input type="email" name="email" required>
            </div>

            <div class="input-group">
                <label>Password</label>
                <input type="password" name="password" required>
            </div>

            <div class="input-group">
                <label>Phone</label>
                <input type="text" name="phone" required>
            </div>

            <button type="submit" class="btn">Register</button>
        </form>

        <div class="link">
            Already have an account? <a href="login.jsp">Login</a>
        </div>
    </div>
</div>

</body>
</html>
