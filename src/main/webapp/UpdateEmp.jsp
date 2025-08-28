<%@ page import="com.shreyansh.basic.dao.EmployeeDaoImpl,com.shreyansh.basic.model.Employee" %>
<%@ page import="java.sql.SQLException" %>
<%
    String empNoStr = request.getParameter("empNo");
    Employee emp = null;

    if(empNoStr != null) {
        try {
            int empNo = Integer.parseInt(empNoStr);
            EmployeeDaoImpl dao = new EmployeeDaoImpl();
            emp = dao.getEmployeeByNo(empNo); // You need to implement this method in DAO
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
%>

<html>
<head><title>Update Employee</title></head>
<body>
<% if(emp != null) { %>
    <h2>Update Employee</h2>
    <form action="UpdateEmpControl.jsp" method="post">
        <input type="hidden" name="empNo" value="<%= emp.getEmpNo() %>" />
        Name: <input type="text" name="empName" value="<%= emp.getEmpName() %>" /><br/><br/>
        Salary: <input type="text" name="empSal" value="<%= emp.getEmpSal() %>" /><br/><br/>
        <input type="submit" value="Update" />
    </form>
<% } else { %>
    <p>Employee not found!</p>
<% } %>
</body>
</html>
