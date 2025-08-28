package com.shreyansh.basic.dao;

import java.sql.SQLException;
import java.util.List;

import com.shreyansh.basic.model.Employee;

public interface EmployeeDao {

	String addRecord(Employee emp) throws SQLException;
	Employee getEmployeeByNo(int empNo) throws SQLException;
	public List<Employee> getAllEmployees() throws SQLException ;
	public boolean updateRecord(Employee emp) throws SQLException;
	public boolean deleteRecord(int empNo) throws SQLException;
}
