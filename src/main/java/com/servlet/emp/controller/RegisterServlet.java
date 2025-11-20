package com.servlet.emp.controller;

import java.io.IOException;

import com.servlet.emp.dao.EmployeeDAO;
import com.servlet.emp.dao.EmployeeDAOImpl;
import com.servlet.emp.dto.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/Register")
public class RegisterServlet extends HttpServlet{
	EmployeeDAO edao=null;
	public RegisterServlet() {
		edao=new EmployeeDAOImpl();
		
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int eid=Integer.parseInt(req.getParameter("eid"));
		String ename=req.getParameter("ename");
		String dept=req.getParameter("department");
		double sal=Double.parseDouble(req.getParameter("salary"));
		long phone=Long.parseLong(req.getParameter("phone"));
		String email=req.getParameter("email");
		String pass=req.getParameter("pass");
		Employee employee=new Employee(eid, ename, dept, sal, phone, pass,email);
		boolean isRegistered=edao.registerEmployee(employee);
		if(isRegistered) {
			req.getRequestDispatcher("login.jsp")
			.forward(req, resp);;
		}
		else {
			req.getRequestDispatcher("Register.jsp")
			.forward(req, resp);;
		}
	}

}
