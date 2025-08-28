<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Employee</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f2f2f2;
        padding: 40px;
    }
    form {
        background-color: #fff;
        padding: 25px;
        border-radius: 10px;
        max-width: 400px;
        margin: auto;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
    }
    label {
        display: block;
        margin-bottom: 8px;
        font-weight: bold;
    }
    input[type="text"], input[type="number"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 20px;
        border: 1px solid #ccc;
        border-radius: 4px;
        box-sizing: border-box;
    }
    input[type="submit"] {
        background-color: #28a745;
        color: white;
        border: none;
        padding: 12px;
        width: 100%;
        cursor: pointer;
        border-radius: 4px;
        font-size: 16px;
    }
    input[type="submit"]:hover {
        background-color: #218838;
    }
</style>
</head>
<body>

<h1 style="text-align:center;">Update Employee</h1>

<form action="UpdateEmpControl.jsp" method="post">
    <label for="empNo">Employee Number:</label>
    <input type="number" id="empNo" name="empNo" required />

    <label for="empName">Employee Name:</label>
    <input type="text" id="empName" name="empName" required />

    <label for="empSal">Employee Salary:</label>
    <input type="number" step="0.01" id="empSal" name="empSal" required />

    <input type="submit" value="Update Employee" />
</form>

</body>
</html>
