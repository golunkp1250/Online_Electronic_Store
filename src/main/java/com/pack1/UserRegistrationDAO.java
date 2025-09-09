package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;


public class UserRegistrationDAO 
{
	public int insertData(CustomerBean cbean)
	{
		int rowCount=0;
		
		try 
		{
			Connection con=DBConnect.getcon();
			PreparedStatement pstmt=con.prepareStatement("insert into customer values(?,?,?,?,?,?,?)");
			System.out.println("Connection Created");
			pstmt.setString(1, cbean.getcUserName());
			pstmt.setString(2, cbean.getcPassword());
			pstmt.setString(3, cbean.getcFname());
			pstmt.setString(4, cbean.getcLname());
			pstmt.setString(5, cbean.getcAddress());
			pstmt.setString(6, cbean.getcMailId());
			pstmt.setString(7, cbean.getcPhoneNo());
			
			rowCount=pstmt.executeUpdate();

		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		
		return rowCount;
	}
}
