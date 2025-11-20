package com.servlet.emp.controller;

import java.io.IOException;
import java.util.List;

import com.servlet.emp.dao.EmployeeDAO;
import com.servlet.emp.dao.EmployeeDAOImpl;
import com.servlet.emp.dto.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/View")
public class ViewServlet extends HttpServlet{
	EmployeeDAO edao=null;
	public ViewServlet() {
		edao=new EmployeeDAOImpl();
	}
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		List<Employee> elist=edao.getAllEmployees();
		if(!elist.isEmpty()) {
			req.setAttribute("emplist", elist);
			req.getRequestDispatcher("ViewAll.jsp")
			.forward(req, resp);
		}
		
	}

}
