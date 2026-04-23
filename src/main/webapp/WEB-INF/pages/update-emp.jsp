<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Update Employee</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #74ebd5, #ACB6E5);
            color: #333;
            text-align: center;
            padding: 30px;
        }
        h2 {
            color: #2c3e50;
            margin-bottom: 20px;
        }
        form {
            background: #ffffff;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
            display: inline-block;
            text-align: left;
        }
        label {
            font-weight: bold;
            color: #34495e;
        }
        input[type="text"], input[type="hidden"] {
            width: 100%;
            padding: 8px;
            margin: 8px 0;
            border: 1px solid #ccc;
            border-radius: 6px;
        }
        input[type="submit"] {
            background: linear-gradient(135deg, #6a11cb, #2575fc);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 14px;
            font-weight: bold;
        }
        input[type="submit"]:hover {
            background: linear-gradient(135deg, #2575fc, #6a11cb);
        }
        a {
            display: inline-block;
            margin-top: 15px;
            text-decoration: none;
            color: #fff;
            background: #27ae60;
            padding: 8px 15px;
            border-radius: 6px;
            font-weight: bold;
        }
        a:hover {
            background: #2ecc71;
        }
    </style>
</head>
<body>
    <h2>Update Employee Details</h2>
    <form action="../update" method="post">
        <input type="hidden" name="id" value="${employee.id}"/>
        
        <label>Name:</label>
        <input type="text" name="name" value="${employee.name}"/><br/>
        
        <label>Department:</label>
        <input type="text" name="department" value="${employee.department}"/><br/>
        
        <label>Salary:</label>
        <input type="text" name="salary" value="${employee.salary}"/><br/>
        
        <label>Designation:</label>
        <input type="text" name="designation" value="${employee.designation}"/><br/>
        
        <input type="submit" value="Update Employee"/>
    </form>
    
    <br/>
    <a href="../listEmp">⬅ Back to Employee List</a>
</body>
</html>
