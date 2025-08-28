package com.shreyansh.basic.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.shreyansh.basic.dao.*;
import com.shreyansh.basic.model.Employee;


public class EmployeeDaoImpl implements EmployeeDao {
	
	private Connection connection;
	private PreparedStatement preparedStatement;
	
	
	public EmployeeDaoImpl() throws ClassNotFoundException, SQLException {
		connection=MyConnection.getConnection();
	}

	@Override
	public String addRecord(Employee emp) throws SQLException {
		String sql = "INSERT INTO spring (empNo, empName, empSal) VALUES (?, ?, ?)";
		PreparedStatement preparedStatement = connection.prepareStatement(sql);
		preparedStatement.setInt(1, emp.getEmpNo());
		preparedStatement.setString(2, emp.getEmpName());		
		preparedStatement.setDouble(3, emp.getEmpSal());		
	 int rowsInserted = preparedStatement.executeUpdate();
		 System.out.print(rowsInserted);

		 if (rowsInserted>0) {
	            System.out.println("Employee added: " + emp.getEmpName());
	            return "success.jsp";
	        } else {
	            return "error.jsp";
	        }
	}
	
	public List<Employee> getAllEmployees() throws SQLException {
	    List<Employee> employees = new ArrayList<>();
	    String sql = "SELECT * FROM spring"; // Change to your actual table name
	    PreparedStatement ps = connection.prepareStatement(sql);
	    ResultSet rs = ps.executeQuery();

	    while (rs.next()) {
	        Employee emp = new Employee();
	        emp.setEmpNo(rs.getInt("empNo"));
	        emp.setEmpName(rs.getString("empName"));
	        emp.setEmpSal(rs.getDouble("empSal"));
	        employees.add(emp);
	    }

	    return employees;
	}
	
	
	public Employee getEmployeeByNo(int empNo) throws SQLException {
	    String sql = "SELECT empNo, empName, empSal FROM spring WHERE empNo = ?";
	    PreparedStatement ps = connection.prepareStatement(sql);
	    ps.setInt(1, empNo);
	    ResultSet rs = ps.executeQuery();

	    if(rs.next()) {
	        Employee emp = new Employee();
	        emp.setEmpNo(rs.getInt("empNo"));
	        emp.setEmpName(rs.getString("empName"));
	        emp.setEmpSal(rs.getDouble("empSal"));
	        return emp;
	    }
	    return null;
	}
	
	public boolean updateRecord(Employee emp) throws SQLException {
	    String sql = "UPDATE spring SET empName = ?, empSal = ? WHERE empNo = ?";
	    PreparedStatement ps = connection.prepareStatement(sql);
	    ps.setString(1, emp.getEmpName());
	    ps.setDouble(2, emp.getEmpSal());
	    ps.setInt(3, emp.getEmpNo());

	    int rows = ps.executeUpdate();
	    return rows > 0;
	}

	public boolean deleteRecord(int empNo) throws SQLException {
	    String sql = "DELETE FROM spring WHERE empNo = ?";
	    PreparedStatement ps = connection.prepareStatement(sql);
	    ps.setInt(1, empNo);

	    int rows = ps.executeUpdate();
	    return rows > 0;
	}



}
