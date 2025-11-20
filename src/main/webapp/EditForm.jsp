<%@page import="com.servlet.emp.dto.Employee" %>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: "Poppins", sans-serif;
        background: linear-gradient(135deg, #00b09b, #ff6f61); /* Teal → Coral blend */
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        animation: fadeBg 6s ease-in-out infinite alternate;
    }

    @keyframes fadeBg {
        0% { background: linear-gradient(135deg, #00b09b, #ff6f61); }
        100% { background: linear-gradient(135deg, #43cea2, #185a9d); } /* Light teal → navy */
    }

    .container {
        background-color: #ffffff;
        width: 320px;
        padding: 25px 30px;
        border-radius: 15px;
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        animation: fadeIn 1s ease;
    }

    h2 {
        text-align: center;
        color: #2c3e50;
        font-size: 24px;
        margin-bottom: 18px;
        position: relative;
    }

    h2::after {
        content: "";
        position: absolute;
        bottom: -6px;
        left: 50%;
        transform: translateX(-50%);
        width: 60px;
        height: 3px;
        background: linear-gradient(90deg, #00b09b, #ff6f61);
        border-radius: 5px;
    }

    label {
        display: block;
        margin-top: 10px;
        color: #34495e;
        font-weight: 600;
        font-size: 14px;
    }

    input[type="text"],
    input[type="number"],
    input[type="password"] {
        width: 100%;
        padding: 8px 10px;
        margin-top: 4px;
        border: 1px solid #ccc;
        border-radius: 6px;
        font-size: 14px;
        transition: all 0.3s ease;
    }

    input:focus {
        border-color: #00b09b;
        box-shadow: 0 0 6px rgba(0, 176, 155, 0.4);
        outline: none;
    }

    input[type="submit"] {
        width: 100%;
        background: linear-gradient(135deg, #00b09b, #ff6f61);
        color: white;
        border: none;
        padding: 10px;
        border-radius: 6px;
        font-size: 15px;
        font-weight: 600;
        margin-top: 18px;
        cursor: pointer;
        transition: transform 0.2s ease, background 0.3s ease;
    }

    input[type="submit"]:hover {
        transform: scale(1.03);
        background: linear-gradient(135deg, #ff6f61, #00b09b);
    }

    @keyframes fadeIn {
        from {
            opacity: 0;
            transform: translateY(-20px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @media (max-width: 480px) {
        .container {
            width: 90%;
            padding: 20px 25px;
        }
        h2 {
            font-size: 20px;
        }
    }
</style>
</head>
<body>
<%
Employee emp=(Employee)request.getAttribute("employee");
%>
<div class="container">
    <h2>Edit Form</h2>
    <form action="Update" method="post">
        <input type="hidden" name="eid" required value="<%= emp.getEid()%>">

        <label>Name:</label>
        <input type="text" name="ename" required value="<%= emp.getEname()%>">

        <label>Department:</label>
        <input type="text" name="department" required value="<%= emp.getDept()%>">

        <label>Salary:</label>
        <input type="text" name="salary" required value="<%= emp.getSalary()%>">

        <label>Phone:</label>
        <input type="number" name="phone" required value="<%= emp.getPhone()%>">

        <label>Email:</label>
        <input type="text" name="email" required value="<%= emp.getEmail()%>">

        <label>Password:</label>
        <input type="password" name="pass" required value="<%= emp.getPassword()%>">

        <input type="submit" value="Update">
    </form>
</div>
</body>
</html>