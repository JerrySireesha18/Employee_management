<%@page import="com.servlet.emp.dto.Employee" %>
<%@page import="java.util.List"%>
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
   List<Employee> elist=(List<Employee>)request.getAttribute("emplist");
%>

<table border="1">
	<tr>
   		<th>Employee Id</th>
		<th>Employee Name</th>
		<th>Department</th>
		<th>Salary</th>
		<th>phone</th>
		<th>Email</th>
		<th>Action</th>
	</tr>
	
	  <% for(Employee emp:elist){ %>
	  <tr>
	  <td><%=emp.getEid() %></td>
	  <td><%=emp.getEname() %></td>
	  <td><%=emp.getDept() %></td>
	  <td><%=emp.getSalary() %></td>
	  <td><%=emp.getPhone() %></td>
	  <td><%=emp.getEmail() %></td>
	  <td>
	  <a href="EditForm?eid=<%=emp.getEid()%>">Edit</a>
	  <a href="Delete?eid=<%= emp.getEid()%>">Delete</a>
	  </td>
	  </tr>
	  
	  <%} %>
</table>
</body>
</html>