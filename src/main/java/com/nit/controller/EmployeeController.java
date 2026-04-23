package com.nit.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;

import com.nit.entity.Employee;
import com.nit.service.EmployeeService;

@Controller
@RequestMapping("/employee")
public class EmployeeController {
	
	@Autowired
	EmployeeService es;
	
	@GetMapping("/homePage")
	public String home() {
		return "home";
	}
	
	@GetMapping("/listEmp")
	public String listAllEmp(Model model) {
		Iterable<Employee> emp = es.getAllEmployees();
		model.addAttribute("employees", emp);
		return "list-emp";
	}
	
	@GetMapping("/addEmp")
    public String showAddForm(Model model) {
        model.addAttribute("employee", new Employee());
        return "add-emp";
    }
	
	@PostMapping("/save")
	public String postMethodName(@ModelAttribute Employee emp) {
		es.addEmployee(emp);
		return "redirect:/employee/listEmp";
	}
	
	@GetMapping("/edit/{id}")
	public String showEditForm(@PathVariable Long id, Model model) {
		Employee emp = es.getEmployeeById(id).get();
		model.addAttribute("employee", emp);
		return "update-emp"; 
	}
	
	@PostMapping("/update")
	public String updateEmp(@ModelAttribute Employee e) {
		es.updateEmployee(e);
		return "redirect:/employee/listEmp";
	}
	
	@PostMapping("/delete")
	public String deleteEmp(@ModelAttribute Employee e) {
		es.deleteEmployee(e.getId());
		return "redirect:/employee/listEmp";
	}
	
	@GetMapping("/delete/{id}")
	public String deleteEmp(@PathVariable Long id) {
	    es.deleteEmployee(id);
	    return "redirect:/employee/listEmp";
	}
	

}
