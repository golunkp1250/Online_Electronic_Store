<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home Page</title>
<style>
	body
	{
		margin: 0;
		padding: 0;
		font-family: Arial,sans-serif;
		background-color: #f4f4f4;
		background: url(./customer1.jpg);
		background-repeat: no-repeat;
		background-size: 110vh;
		height: 100vh;
		background-position: center;
		text-align: center;
		background-size:cover;
	}
	.container
	{
		position: absolute;
		top: 20%;
		left: 25%;
		padding: 20px;
		text-align: center;
		border-radius: 15px;
		transition: box-shadow 0.5s ease;
	}
	.container:hover
	{
		visibility: visible;
		box-shadow: 0 4px 50px rgba(0, 0, 0, 0.5);
	}
	a
	{
		font-size: 20px;
		text-decoration: none;
		padding: 5px;
		border-radius: 10px;
		transition: box-shadow 0.5s ease;
	}
	a:hover
	{
		visibility: visible;
		box-shadow: 0 4px 50px rgba(0, 0, 0, 0.5);
	}
</style>
</head>
<body>
	<div class="container">
	<%
		CustomerBean cb=(CustomerBean)session.getAttribute("cbean");
		out.println("<h1>Welcome : "+cb.getcUserName()+"</h1><br><br>");
	%>
	
	<a href="view2">View Product</a><br><br>
	<a href="logout">Logout</a>
	</div>
</body>
</html>