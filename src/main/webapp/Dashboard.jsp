<%@page import="com.servlet.emp.dto.Employee"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
  Employee emp=(Employee)session.getAttribute("employee");
  if(emp==null){
	  %>
	  <h3 style="color=red">Please login</h3>
	  <% 
	  //request.getRequestDispatcher("login.jsp").include(req,resp);
	  response.sendRedirect("login.jsp");
	  return;
  }
%>
<h1>Hello,<%= emp.getEname() %></h1>
<h1>Welcome to Employee Dashboard</h1>
</body>
</html>