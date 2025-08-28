



<%@ page import="com.shreyansh.basic.model.Employee,com.shreyansh.basic.dao.EmployeeDaoImpl" %>

<jsp:useBean id="emp" class="com.shreyansh.basic.model.Employee" />
<jsp:useBean id="dao" class="com.shreyansh.basic.dao.EmployeeDaoImpl" />

<jsp:setProperty name="emp" property="*" />

<jsp:forward page="<%= dao.addRecord(emp) %>" />
