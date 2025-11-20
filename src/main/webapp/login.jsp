<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
    /* Basic reset */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: "Poppins", sans-serif;
        background: linear-gradient(135deg, #00b09b, #ff6f61); /* Teal to Coral */
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        animation: bgShift 6s ease-in-out infinite alternate;
    }

    @keyframes bgShift {
        0% { background: linear-gradient(135deg, #00b09b, #ff6f61); }
        100% { background: linear-gradient(135deg, #43cea2, #185a9d); }
    }

    .login-box {
        background: #ffffff;
        padding: 30px 35px;
        border-radius: 15px;
        width: 300px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.2);
        text-align: center;
        animation: fadeIn 1s ease;
    }

    h2 {
        color: #2d3436;
        font-size: 24px;
        margin-bottom: 20px;
        position: relative;
    }

    h2::after {
        content: "";
        position: absolute;
        bottom: -6px;
        left: 50%;
        transform: translateX(-50%);
        width: 50px;
        height: 3px;
        background: linear-gradient(90deg, #00b09b, #ff6f61);
        border-radius: 5px;
    }

    label {
        display: block;
        text-align: left;
        margin-top: 10px;
        color: #333;
        font-weight: 600;
        font-size: 14px;
    }

    input[type="text"],
    input[type="password"] {
        width: 100%;
        padding: 8px 10px;
        margin-top: 5px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        transition: 0.3s ease;
    }

    input:focus {
        border-color: #00b09b;
        box-shadow: 0 0 6px rgba(0, 176, 155, 0.4);
        outline: none;
    }

    input[type="submit"] {
        width: 100%;
        background: linear-gradient(135deg, #00b09b, #ff6f61);
        color: #fff;
        border: none;
        padding: 10px;
        border-radius: 6px;
        font-size: 15px;
        font-weight: 600;
        margin-top: 20px;
        cursor: pointer;
        transition: transform 0.2s ease, background 0.3s ease;
    }

    input[type="submit"]:hover {
        transform: scale(1.03);
        background: linear-gradient(135deg, #ff6f61, #00b09b);
    }

    p {
        margin-top: 12px;
        font-size: 13px;
        color: #555;
    }

    a {
        color: #00b09b;
        text-decoration: none;
        font-weight: 600;
    }

    a:hover {
        text-decoration: underline;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(-20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>

<body>

<div class="login-box">
    <h2>Login</h2>
    <form action="login" method="post">
        <label>Enter Email:</label>
        <input type="text" name="email" required>

        <label>Enter Password:</label>
        <input type="password" name="pass" required>

        <input type="submit" value="Login">
    </form>

    <p>Don't have an account? <a href="register.jsp">Register</a></p>
</div>

</body>
</html>
