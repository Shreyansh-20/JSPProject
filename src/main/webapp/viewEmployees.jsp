<%@ page import="java.util.*,com.shreyansh.basic.dao.EmployeeDaoImpl,com.shreyansh.basic.model.Employee" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Employees</title>
    <style>
        table {
            width: 80%;
            margin: 50px auto;
            border-collapse: collapse;
            background-color: #f0f0f0;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: center;
        }
        h2 {
            text-align: center;
        }
        a.action-link {
            margin: 0 5px;
            padding: 5px 10px;
            text-decoration: none;
            border-radius: 3px;
            color: white;
        }
        a.update-link {
            background-color: #28a745; /* green */
        }
        a.delete-link {
            background-color: #dc3545; /* red */
        }
    </style>
</head>
<body>
    <h2>All Employee Records</h2>

    <%
        EmployeeDaoImpl dao = new EmployeeDaoImpl();
        List<Employee> empList = dao.getAllEmployees();
    %>

    <table>
        <thead>
            <tr>
                <th>Employee No</th>
                <th>Employee Name</th>
                <th>Employee Salary</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (Employee emp : empList) {
            %>
                <tr>
                    <td><%= emp.getEmpNo() %></td>
                    <td><%= emp.getEmpName() %></td>
                    <td><%= emp.getEmpSal() %></td>
                    <td>
                        <a class="action-link update-link" href="UpdateEmp.jsp?empNo=<%= emp.getEmpNo() %>">Update</a>
                        <a class="action-link delete-link" href="DeleteEmp.jsp?empNo=<%= emp.getEmpNo() %>">Delete</a>
                    </td>
                </tr>
            <%
                }
            %>
        </tbody>
    </table>

</body>
</html>
