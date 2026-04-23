<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management</title>
<style>
    body {
        background: linear-gradient(270deg, #ff9a9e, #fad0c4, #fbc2eb, #a6c1ee, #84fab0, #8fd3f4);
        background-size: 1200% 1200%;
        animation: gradientShift 20s ease infinite;
        font-family: 'Segoe UI', Arial, sans-serif;
        text-align: center;
        padding: 60px;
        margin: 0;
    }
    h1 {
        color: #2c3e50;
        text-shadow: 2px 2px 6px rgba(0,0,0,0.2);
        font-size: 42px;
        margin-bottom: 40px;
        animation: fadeInDown 1.2s ease, pulse 3s infinite;
    }
    .button-container {
        display: flex;
        justify-content: center;
        gap: 40px;
        flex-wrap: wrap;
    }
    a {
        display: inline-block;
        padding: 18px 35px;
        text-decoration: none;
        font-size: 20px;
        font-weight: bold;
        color: white;
        border-radius: 12px;
        background: linear-gradient(135deg, #00c6ff, #0072ff);
        box-shadow: 0px 6px 12px rgba(0,0,0,0.25);
        transition: all 0.4s ease;
        position: relative;
        overflow: hidden;
    }
    /* Animated glowing border */
    a::before {
        content: "";
        position: absolute;
        top: -2px; left: -2px; right: -2px; bottom: -2px;
        border-radius: 14px;
        background: linear-gradient(45deg, #ff512f, #dd2476, #00c6ff, #0072ff);
        z-index: -1;
        filter: blur(8px);
        opacity: 0;
        transition: opacity 0.4s ease;
    }
    a:hover::before {
        opacity: 1;
    }
    /* Glow + scale effect on hover */
    a:hover {
        background: linear-gradient(135deg, #ff512f, #dd2476);
        transform: scale(1.15) rotate(-2deg);
        box-shadow: 0px 0px 25px rgba(255, 81, 47, 0.8);
    }
    .footer {
        margin-top: 60px;
        font-size: 14px;
        color: #555;
        border-top: 2px solid transparent;
        border-image: linear-gradient(to right, #ff512f, #dd2476);
        border-image-slice: 1;
        padding-top: 10px;
    }
    @keyframes fadeInDown {
        from { opacity: 0; transform: translateY(-30px); }
        to { opacity: 1; transform: translateY(0); }
    }
    @keyframes pulse {
        0% {transform: scale(1);}
        50% {transform: scale(1.05);}
        100% {transform: scale(1);}
    }
    @keyframes gradientShift {
        0% {background-position: 0% 50%;}
        50% {background-position: 100% 50%;}
        100% {background-position: 0% 50%;}
    }
</style>
</head>
<body>
    <h1>🌟 Employee Management System 🌟</h1>
    <div class="button-container">
        <a href="listEmp">📋 Show All Employees</a>
        <a href="addEmp">➕ Add New Employee</a>
    </div>
    <div class="footer">
        <p>Designed with ❤️ for efficient employee management</p>
    </div>
</body>
</html>
