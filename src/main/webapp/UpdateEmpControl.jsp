<%@ page import="com.shreyansh.basic.dao.EmployeeDaoImpl,com.shreyansh.basic.model.Employee" %>
<%@ page import="java.sql.SQLException" %>

<%
    String empNoStr = request.getParameter("empNo");
    String empName = request.getParameter("empName");
    String empSalStr = request.getParameter("empSal");

    try {
        int empNo = Integer.parseInt(empNoStr);
        double empSal = Double.parseDouble(empSalStr);

        Employee emp = new Employee();
        emp.setEmpNo(empNo);
        emp.setEmpName(empName);
        emp.setEmpSal(empSal);

        EmployeeDaoImpl dao = new EmployeeDaoImpl();
        boolean updated = dao.updateRecord(emp); // You need to implement this method in DAO

        if(updated) {
            response.sendRedirect("viewEmployees.jsp");
        } else {
            out.println("Update failed!");
        }
    } catch(Exception e) {
        e.printStackTrace();
        out.println("Error: " + e.getMessage());
    }
%>
