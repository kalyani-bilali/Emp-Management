package com.nit.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.nit.entity.Employee;
import com.nit.repository.EmployeeRepository;

@Service
public class EmployeeService implements IEmpService{

	@Autowired
	EmployeeRepository er;
	
	@Override
	public void addEmployee(Employee e) {
		Long id = e.getId();
		if(er.existsById(id)) {
			System.out.println("Employee Already Present with Id: "+id);
		}
		else {
			er.save(e);
			System.out.println("Employee Added Succesfully!");
		}
		
	}

	@Override
	public Iterable<Employee> getAllEmployees() {
		List<Employee> all = er.findAll();
		return all;
	}

	@Override
	public Optional<Employee> getEmployeeById(Long id) {
		return er.findById(id);
	}

	@Override
	public void updateEmployee(Employee e) {
		er.save(e);
	}

	@Override
	public void deleteEmployee(Long id) {
		er.deleteById(id);
	}
	


}
