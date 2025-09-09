package com.pack1;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/REG")
public class UserRegistrationServlet extends HttpServlet
{
	@Override
	protected void doPost(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		CustomerBean cbean=new CustomerBean();
		cbean.setcUserName(req.getParameter("uname"));
		cbean.setcPassword(req.getParameter("upwd"));
		cbean.setcFname(req.getParameter("ufname"));
		cbean.setcLname(req.getParameter("ulname"));
		cbean.setcAddress(req.getParameter("uaddress"));
		cbean.setcMailId(req.getParameter("umail"));
		cbean.setcPhoneNo(req.getParameter("uphone"));
		
		UserRegistrationDAO uDAO=new UserRegistrationDAO();
		int rowCount=uDAO.insertData(cbean);
		
		if(rowCount>0)
		{
			req.setAttribute("msg", "User Registration Successfully");
			RequestDispatcher rd=req.getRequestDispatcher("Register.jsp");
			rd.forward(req, res);
		}
		else
		{
			req.setAttribute("msg", "User Registration Failed");
			RequestDispatcher rd=req.getRequestDispatcher("Register.jsp");
			rd.forward(req, res);
		}
	}
}
