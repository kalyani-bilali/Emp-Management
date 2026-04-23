<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee List</title>
<style>
    body {
        background: linear-gradient(to right, #ffecd2, #fcb69f);
        font-family: Arial, sans-serif;
        text-align: center;
        padding: 30px;
    }
    h2 {
        color: #2e8b57;
        text-shadow: 2px 2px 4px #aaa;
    }
    table {
        width: 85%;
        margin: auto;
        border-collapse: collapse;
        box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
    }
    th {
        background: linear-gradient(to right, #00c6ff, #0072ff);
        color: white;
        padding: 12px;
        font-size: 16px;
        text-transform: uppercase;
    }
    td {
        padding: 10px;
        text-align: center;
        border: 1px solid #ddd;
    }
    tr:nth-child(even) {
        background-color: #f2f2f2;
    }
    tr:nth-child(odd) {
        background-color: #ffe4e1;
    }
    tr:hover {
        background-color: #ffdab9;
        transform: scale(1.02);
        transition: 0.3s;
    }
    .action-btn {
        text-decoration: none;
        padding: 6px 12px;
        border-radius: 6px;
        font-weight: bold;
        color: white;
        margin: 2px;
        box-shadow: 0px 3px 6px rgba(0,0,0,0.2);
        transition: 0.3s;
    }
    .edit-btn {
        background: linear-gradient(to right, #56ab2f, #a8e063);
    }
    .edit-btn:hover {
        background: linear-gradient(to right, #43cea2, #185a9d);
        transform: scale(1.1);
    }
    .delete-btn {
        background: linear-gradient(to right, #ff512f, #dd2476);
    }
    .delete-btn:hover {
        background: linear-gradient(to right, #c31432, #240b36);
        transform: scale(1.1);
    }
    .nav-buttons {
        margin-top: 20px;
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
<script>
    function confirmDelete(empName) {
        return confirm("Are you sure you want to delete " + empName + "?");
    }
</script>
</head>
<body>

<h2>List of Employees</h2>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Department</th>
        <th>Salary</th>
        <th>Designation</th>
        <th>Actions</th>
    </tr>

    <c:forEach var="emp" items="${employees}">
        <tr>
            <td>${emp.id}</td>
            <td>${emp.name}</td>
            <td>${emp.department}</td>
            <td>${emp.salary}</td>
            <td>${emp.designation}</td>
            <td>
                <a class="action-btn edit-btn" href="edit/${emp.id}">✏️ Edit</a>
                <a class="action-btn delete-btn" 
                   href="delete/${emp.id}" 
                   onclick="return confirmDelete('${emp.name}');">🗑️ Delete</a>
            </td>
        </tr>
    </c:forEach>
</table>

<div class="nav-buttons">
    <a href="homePage">🏠 Back to Home</a>
    <a href="addEmp">➕ Add Employee</a>
</div>

</body>
</html>
