<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Employee</title>
<style>
    body {
        background: linear-gradient(to right, #ffecd2, #fcb69f);
        font-family: Arial, sans-serif;
        color: #333;
        text-align: center;
        padding: 20px;
    }
    h2 {
        color: #00bfff;
        text-shadow: 2px 2px 4px #555;
    }
    form {
        background: #ffffffcc;
        border-radius: 10px;
        padding: 20px;
        width: 350px;
        margin: auto;
        box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
        text-align: left;
    }
    label {
        display: block;
        margin-top: 10px;
        font-weight: bold;
        color: #444;
    }
    input[type="text"], input[type="number"] {
        width: 95%;
        padding: 8px;
        margin-top: 5px;
        border: 2px solid #00bfff;
        border-radius: 5px;
        outline: none;
        transition: 0.3s;
    }
    input[type="text"]:focus, input[type="number"]:focus {
        border-color: #ff6347;
        box-shadow: 0 0 8px #ff6347;
    }
    .button-container {
        text-align: center; /* centers the button */
        margin-top: 15px;
    }
    input[type="submit"] {
        padding: 10px 20px;
        background: linear-gradient(to right, #00bfff, #ff6347);
        border: none;
        border-radius: 5px;
        color: white;
        font-weight: bold;
        cursor: pointer;
        transition: 0.3s;
    }
    input[type="submit"]:hover {
        background: linear-gradient(to right, #ff6347, #00bfff);
        transform: scale(1.05);
    }
    .nav-buttons a {
        display: inline-block;
        margin: 10px;
        padding: 12px 25px;
        text-decoration: none;
        font-size: 16px;
        font-weight: bold;
        color: white;
        border-radius: 8px;
        background: linear-gradient(to right, #00c6ff, #0072ff);
        box-shadow: 0px 4px 8px rgba(0,0,0,0.2);
        transition: 0.3s;
    }
    .nav-buttons a:hover {
        background: linear-gradient(to right, #ff512f, #dd2476);
        transform: scale(1.1);
    }
</style>
</head>
<body>
<h2>Add Employee</h2>
    <form action="save" method="post">
        <label>🆔 ID:</label>
        <input type="number" name="id" required /><br>

        <label>👤 Name:</label>
        <input type="text" name="name" required /><br>

        <label>🏢 Department:</label>
        <input type="text" name="department" required /><br>

        <label>💰 Salary:</label>
        <input type="number" name="salary" required /><br>

        <label>💼 Designation:</label>
        <input type="text" name="designation" required /><br>

        <!-- Centered Save button -->
        <div class="button-container">
            <input type="submit" value="Save" />
        </div>
    </form>
    
    <div class="nav-buttons">
        <a href="homePage">🏠 Back to Home</a>
    </div>
</body>
</html>
