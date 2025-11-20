package com.servlet.emp.controller;

import java.io.IOException;
import java.io.PrintWriter;

import com.servlet.emp.dao.EmployeeDAO;
import com.servlet.emp.dao.EmployeeDAOImpl;
import com.servlet.emp.dto.Employee;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/login")
public class LoginServlet extends HttpServlet{
	EmployeeDAO edao=null;
	public LoginServlet() {
		edao=new EmployeeDAOImpl();
	}
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email=req.getParameter("email");
		String password=req.getParameter("pass");
		Employee emp=edao.loginEmployee(email, password);
		HttpSession session=req.getSession();
		System.out.println("created session object");
		resp.setContentType("text/html");
		PrintWriter out=resp.getWriter();
		if(emp!=null) {
			System.out.println("Employee object found "+emp);
			session.setAttribute("employee", emp);
			out.print("Logged In Successfully");
			req.getRequestDispatcher("Dashboard.jsp")
			.forward(req, resp);
		}
	}

}
