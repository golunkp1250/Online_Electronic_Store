package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class CustomerLoginDAO 
{
	public CustomerBean checkCustomerLogin(String cUserName,String cpwd)
	{
		CustomerBean cbean=null;
		try
		{
			Connection con=DBConnect.getcon();
			PreparedStatement pstmt=con.prepareStatement("select *from customer where UNAME=? and PWORD=?");
			pstmt.setString(1, cUserName);
			pstmt.setString(2, cpwd);
			ResultSet rs=pstmt.executeQuery();
			
			if(rs.next())
			{
				cbean=new CustomerBean();
				cbean.setcUserName(rs.getString(1));
				cbean.setcPassword(rs.getString(2));
				cbean.setcFname(rs.getString(3));
				cbean.setcLname(rs.getString(4));
				cbean.setcAddress(rs.getString(5));
				cbean.setcMailId(rs.getString(6));
				cbean.setcPhoneNo(rs.getString(7));
			}
			
		}
		catch (Exception e) 
		{
			
			e.printStackTrace();
		}
		
		return cbean;
	}
}
