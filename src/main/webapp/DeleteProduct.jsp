<%@page import="java.beans.beancontext.BeanContextServiceProviderBeanInfo"%>
<%@page import="com.pack1.AdminBean"%>
<%@page import="com.pack1.ProductBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f4f4f4;
        text-align: center;
        margin: 50px;
        background: url('./delete.jpg');
        background-repeat: no-repeat;
  			background-size: 200vh;
    		background-position: center;
    		text-align: center;
			background-size: cover;
		   	height: 100vh;
    }
    h1 {
        color: #333;
    }
    a {
        display: inline-block;
        padding: 10px 20px;
        margin: 10px;
        text-decoration: none;
        color: white;
        background-color: #007bff;
        border-radius: 5px;
    }
    a:hover {
        background-color: #0056b3;
    }
    .container {
        background: rgba(255, 255, 255, 0.8);
        padding: 20px;
        border-radius: 10px;
        box-shadow: 0px 0px 10px rgba(0, 0, 0, 0.1);
        display: inline-block;
    }
</style>
</head>
<body>
<div class="container">
	<h1>
	<%
		AdminBean abean=(AdminBean)session.getAttribute("abean");
		ProductBean pbean = (ProductBean) request.getAttribute("pbean");
		String msg=(String)request.getAttribute("msg");
		out.println("Hello Mr "+abean.getaFname()+
				", You have Successfully removed" +
				pbean.getpName() + " from store.<br><br>");
	%>
	</h1>
	<a href="Addproduct.html">Add Product</a><br><br>
	<a href="view1">View Product</a><br><br>
	<a href="Logout">Logout</a>
	</div>
</body>
</html>