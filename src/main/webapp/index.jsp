<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Management System</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f9f9f9;
        padding: 20px;
    }

    h1 {
        color: #333;
    }

    .nav-links {
        margin-top: 20px;
    }

    .nav-links a {
        display: inline-block;
        margin: 10px 15px;
        padding: 10px 15px;
        background-color: #007BFF;
        color: white;
        text-decoration: none;
        border-radius: 5px;
        transition: background-color 0.3s ease;
    }

    .nav-links a:hover {
        background-color: #0056b3;
    }
</style>
</head>
<body>

<h1>Employee Management System</h1>

<div class="nav-links">
    <a href="AddEmp.jsp">Add Employee</a>
    <a href="Update.jsp">Update Employee</a>
    <a href="Remove.jsp">Delete Employee</a>
    <a href="viewEmployees.jsp">View Employees</a>
</div>

</body>
</html>
