<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login | FoodFleet</title>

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

/* ===== LOGIN CARD ===== */
.login-container {
    display: flex;
    justify-content: center;
    align-items: center;
    height: calc(100vh - 60px);
}

.login-card {
    background-color: #ffffff;
    width: 360px;
    padding: 30px;
    border-radius: 8px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
}

.login-card h2 {
    text-align: center;
    margin-bottom: 20px;
    color: #333;
}

.login-card input {
    width: 100%;
    padding: 10px;
    margin-bottom: 14px;
    border-radius: 4px;
    border: 1px solid #ccc;
}

.login-card button {
    width: 100%;
    padding: 10px;
    background-color: #ff5722;
    color: #ffffff;
    border: none;
    border-radius: 4px;
    font-size: 16px;
    cursor: pointer;
}

.login-card button:hover {
    opacity: 0.9;
}

.error {
    color: red;
    text-align: center;
    margin-bottom: 10px;
    font-size: 14px;
}

.register-link {
    text-align: center;
    margin-top: 15px;
}

.register-link a {
    text-decoration: none;
    color: #ff5722;
    font-weight: bold;
}
</style>
</head>

<body>

<!-- NAVBAR -->
<header class="topbar">
    <a href="rest" class="brand">FoodFleet</a>
</header>

<!-- LOGIN FORM -->
<div class="login-container">
    <div class="login-card">

        <h2>Login</h2>

        <%-- Error Message --%>
        <%
        String error = request.getParameter("error");
        if (error != null) {
        %>
            <div class="error">Invalid email or password</div>
        <%
        }
        %>

        <form action="login" method="post">
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>

            <button type="submit">Login</button>
        </form>

        <div class="register-link">
            New user? <a href="register.jsp">Create Account</a>
        </div>

    </div>
</div>

</body>
</html>
