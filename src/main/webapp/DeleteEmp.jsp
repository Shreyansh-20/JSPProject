<%@ page import="com.shreyansh.basic.dao.EmployeeDaoImpl" %>
<%@ page import="java.sql.SQLException" %>

<%
    String empNoStr = request.getParameter("empNo");
    try {
        int empNo = Integer.parseInt(empNoStr);
        EmployeeDaoImpl dao = new EmployeeDaoImpl();
        boolean deleted = dao.deleteRecord(empNo);  // You need to implement this method

        if(deleted) {
            response.sendRedirect("viewEmployees.jsp");
        } else {
            out.println("Delete failed!");
        }
    } catch(Exception e) {
        e.printStackTrace();
        out.println("Error: " + e.getMessage());
    }
%>
