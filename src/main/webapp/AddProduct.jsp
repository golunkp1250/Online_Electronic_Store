<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View</title>
<style>
	body
	{
		padding: 50px;
		font-family: Arial,sans-serif;
		background-color: #f4f4f4;
		background: url(./image2.jpg);
		background-repeat: no-repeat;
		background-size: 250vh;
		background-position: center;
		text-align: center;
		background-size:cover;
		height: 80vh;
	}
	h1
	{
		color: #333;
	}
	.container
	{
		background: rgba(255,255,255,0.1);
		padding-left: 10%;
		padding-right: 10%;
		border-radius: 10px;
		box-shadow: 0px 0px 10px rgba(0,0,0,0.1);
		display: inline-block;
	}
	a
	{
		display: block;
		text-decoration: none;
		color: white;
		background: #007bff;
		padding: 10px;
		margin: 10px auto;
		width: 250px;
		border-radius: 8px;
	}
	a:hover
	{
		background: #0056b3;
	}
</style>
</head>
<body>
	<div class="container">
		<%
			AdminBean abean=(AdminBean)session.getAttribute("abean");	
			String msg=(String)request.getAttribute("msg");
		
			out.println("Mr. "+abean.getaFname()+" "+msg+"<br><br>");
		%>
	
		<a href="Addproduct.html">Add Product</a><br><br>
		<a href="view1">View Product</a><br><br>
		<a href="Logout">Logout</a>
	</div>
</body>
</html>