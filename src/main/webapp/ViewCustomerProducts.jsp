<%@page import="java.util.Iterator"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View</title>
<style>
	body{
		background: url('./image.jpg');
		margin: 0;
		padding: 0;
		font-family: Arial,sans-serif;
		background-position: center;
		background-repeat: no-repeat;
		text-align: center;
		background-color: f4f4f9;
		background-size: 200vh;
		background-size: cover;
		height: 100vh;
		font-family: "Noto Serif", serif;
	}
	.container
	{
		font-size: 20px;
		display: block;
		position: absolute;
		top: 10%;
		padding: 20px;
		text-align: center;
		color: white;
		background: rgba(255,255,255,0.1);
		border-radius: 15px;
		box-shadow: 0px 4px 15px rgba(0,0,0,0.1);
		text-decoration: none;
		
	}
	a
	{
		display: block;
		text-decoration: none;
		color: white;
		border-radius: 5px;
		padding: 5px;
		border-radius: 15px;
		text-decoration: none;
		
		visibility: visible;
		box-shadow: 0 4px 8px rgba(33, 47, 61, 0.1);
		background-color: #273746;
	}
	a:hover
	{
		visibility: visible;
		box-shadow: 
			inset 0 -3em 3em rgb(0 200 0 / 30%),
    		0 0 0 2px white,
    		0.3em 0.3em 1em rgb(200 0 0 / 60%);
	}
	.log
	{
		text-decoration: none;
		color: white;
		border-radius: 20px;
		padding: 5px;
	}
</style>
</head>
<body>
    <div class="container">
        <h2>
            <%
                CustomerBean cbean = (CustomerBean) session.getAttribute("cbean");
                ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("ProductsList");
                out.println("<i>Hello " + cbean.getcFname() + "!!!</i><br><br>");
            %>
        </h2>
        <%
            if (al.size() == 0) {
                out.println("<p>Products are NOT available!!!</p>");
            } else {
        %>
        <table>
            <tr>
                <th>Code</th>
                <th>Name</th>
                <th>Company</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Action</th>
            </tr>
            <%
                Iterator<ProductBean> i = al.iterator();
                while (i.hasNext()) {
                    ProductBean pb = i.next();
            %>
            <tr>
                <td><%= pb.getpCode() %></td>
                <td><%= pb.getpName() %></td>
                <td><%= pb.getpCompany() %></td>
                <td><%= pb.getpPrice() %></td>
                <td><%= pb.getpQuantity() %></td>
                <td><a href='buy?pcode=<%= pb.getpCode() %>'>Buy</a></td>
            </tr>
            <% } %>
        </table>
        <% } %>
        <a class="logout" href="logout">Logout</a>
    </div>
</body>
</html>