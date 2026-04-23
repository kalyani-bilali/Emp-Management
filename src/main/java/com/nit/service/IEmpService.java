package com.nit.service;

import java.util.Optional;

import com.nit.entity.Employee;

public interface IEmpService {
	public void addEmployee(Employee e);

	public Iterable<Employee> getAllEmployees();

	public Optional<Employee> getEmployeeById(Long id);

	public void updateEmployee(Employee e);

	public void deleteEmployee(Long id);

}
