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
@WebServlet("/EditForm")
public class EditFormServlet extends HttpServlet{
	EmployeeDAO edao=null;
	public EditFormServlet() {
		edao=new EmployeeDAOImpl();
	}
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int empId=Integer.parseInt(req.getParameter("eid"));
		Employee emp=edao.findEmployeeById(empId);
		if(emp!=null) {
			req.setAttribute("employee", emp);
			req.getRequestDispatcher("EditForm.jsp")
			.forward(req, resp);;
		}
	}

}
