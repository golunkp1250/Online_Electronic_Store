package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.annotation.WebServlet;

public class DeleteProductDAO 
{
	public int deleteProduct(ProductBean pb)
	{
		int rowCount=0;
		try
		{
			Connection con=DBConnect.getcon();
			PreparedStatement pstmt=con.prepareStatement("delete from product where pcode=?");
			pstmt.setString(1, pb.getpCode());
			rowCount=pstmt.executeUpdate();
			
		}
		catch (Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}
}
