<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome</title>
<style>
	@import url('https://fonts.googleapis.com/css?family=Belanosima:wght@406; 600; 760&family=Space Grotesk:wght@300..700&display-swap);
</style>
<style>
	body
	{
		font-family: Arial,sans-serif;
		background-color: #f4f4f4;
		background: url(./wlcadmin.jpg);
		background-repeat: no-repeat;
		background-size: 250vh;
		background-position: center;
		text-align: center;
		background-size:cover;
		height: 100vh;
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
		visibility: visible;
		box-shadow: 0 4px 50px rgba(0, 0, 0, 0.5);
	}
	.container:hover
	{
	
		visiblity: visible;
		box-shadow: 
		inset 0 -3em 6em rgb(0 200 0 / 30%),
    		0 0 0 2px white,
    		0.3em 0.3em 1em rgb(200 0 0 / 60%);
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
	<h1>
	<%
		AdminBean abean=(AdminBean)session.getAttribute("abean");
		out.println("Welcome Mr."+abean.getaFname()+"<br><br>");
	%>
	</h1>
	<a href="Addproduct.html">Add Product</a><br><br>
	<a href="view1">View Product</a><br><br>
	<a href="Logout">Logout</a>
	</div>
</body>
</html>