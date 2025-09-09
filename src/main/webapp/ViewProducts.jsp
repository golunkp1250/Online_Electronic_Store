<%@page import="java.util.Iterator"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Product</title>
<style>
	body
	{
		background: url('./view.png');
		margin: 0;
		padding: 0;
		font-family: Arial,sans-serif;
		background-position: center;
		background-repeat: repeat;
		text-align: center;
		background-color: f4f4f9;
		background-size: 250vh;
		background-size: cover;
		height: 100vh;
		font-family: "Noto Serif", serif;
	}
	.container
	{
		position: absolute;
		padding: 10px;
		margin-left: 40%;
		margin-top: 20px;
		border-radius: 10px;
		box-shadow: 0 0 10px rgba(0,0,0,0.5);
		text-align: center;
		justify-content: center;
		background: rgba(255,255,255,0.5);
		transition: box-shadow 0.5s ease;
	}
	.container:hover
	{
		visibility: visible;
		background-color: #73c6b6;
		box-shadow: 
		inset 0 -3em 3em rgb(0 200 0 / 30%),
    		0 0 0 2px white,
    		0.3em 0.3em 1em rgb(200 0 0 / 60%);
	}
	a
	{
		display: block;
		color: #2c3e50;
		background-color: white;
		margin-top: 2%;
		text-decoration: none;
		border-radius: 10px;
		padding: 2%;
		transition: box-shadow 0.5s ease;
		
	}
	a [href="edit"]
	{
		background-color: #bb8fce;
	}
	a:hover
	{
		visibility: visible;
		background-color: #2e86c1;
		box-shadow: 0 4px 50px rgba(0, 0, 0, 0.8);
	}
	.log
	{
		background-color: #bb8fce;
		margin-top: 10%;
		margin-left: 30%;
		margin-right: 30%;
	}
</style>
</head>
<body>
	<div class="container">
    <h3 class="text-center">Product Details</h3>
    <div class="text-center">
        <%
            AdminBean abean = (AdminBean) session.getAttribute("abean");
            ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("ProductsList");
        %>
        <p><strong>Hello, <%= abean.getaFname() %>!!! These are available product details:</strong></p>
        
        <% if (al == null || al.size() == 0) { %>
            <p class="text-danger">Products are NOT available!</p>
        <% } else { %>
            <table class="table table-bordered table-striped">
                <thead class="table-dark">
                    <tr>
                        <th>Code</th>
                        <th>Name</th>
                        <th>Company</th>
                        <th>Price</th>
                        <th>Quantity</th>
                        <th>Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <% Iterator<ProductBean> i = al.iterator();
                    while (i.hasNext()) {
                        ProductBean pb = i.next(); %>
                        <tr>
                            <td><%= pb.getpCode() %></td>
                            <td><%= pb.getpName() %></td>
                            <td><%= pb.getpCompany() %></td>
                            <td><%= pb.getpPrice() %></td>
                            <td><%= pb.getpQuantity() %></td>
                            <td>
                                <a href='edit?pcode=<%= pb.getpCode() %>' class="btn btn-warning btn-sm">Edit</a>
                                <a href='delete?pcode=<%= pb.getpCode() %>' class="btn btn-danger btn-sm">Delete</a>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } %>
	<a class="log" href="logout">Logout</a>
	</div>
</body>
</html>