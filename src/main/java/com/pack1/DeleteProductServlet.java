package com.pack1;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/delete")
public class DeleteProductServlet extends HttpServlet
{
	@Override
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		HttpSession session=req.getSession(false);
		if(session==null)
		{
			req.setAttribute("msg", "Session Expired!!!");
			RequestDispatcher rd=req.getRequestDispatcher("AdminLogin.html");
			rd.forward(req, res);
			return;
			
		}
		//else
		//{
			//String pcode=req.getParameter("pcode");
			//ArrayList<ProductBean> al=(ArrayList<ProductBean>)session.getAttribute("ProductList");
			//ProductBean pb=null;
			//Iterator<ProductBean> i=al.iterator();
			//while(i.hasNext())
			//{
				//pb=i.next();
				//if(pcode.equals(pb.getpCode()))
				//{
					//break;
				//}
			//}
			
			//int rowCount=new DeleteProductDAO().deleteProduct(pb);
			//if(rowCount>0)
			//{
				//req.setAttribute("pbean",pb);
				//RequestDispatcher rd=req.getRequestDispatcher("DeleteProduct.jsp");
				//rd.forward(req, res);
			//}
		//}
		String pcode = req.getParameter("pcode");

        // Get product list from session
        ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("ProductList");
        if (al == null) {
            req.setAttribute("msg", "No product list found in session!");
            RequestDispatcher rd = req.getRequestDispatcher("ErrorPage.jsp");
            rd.forward(req, res);
            return;
        }

        // Find product by code
        ProductBean pb = null;
        for (ProductBean product : al) {
            if (pcode != null && pcode.equals(product.getpCode())) {
                pb = product;
                break;
            }
        }

        if (pb == null) {
            req.setAttribute("msg", "Product not found!");
            RequestDispatcher rd = req.getRequestDispatcher("ErrorPage.jsp");
            rd.forward(req, res);
            return;
        }

        // Delete product
        int rowCount = new DeleteProductDAO().deleteProduct(pb);

        if (rowCount > 0) {
            req.setAttribute("pbean", pb);
            RequestDispatcher rd = req.getRequestDispatcher("DeleteProduct.jsp");
            rd.forward(req, res);
        } else {
            req.setAttribute("msg", "Failed to delete product!");
            RequestDispatcher rd = req.getRequestDispatcher("ErrorPage.jsp");
            rd.forward(req, res);
        }
	}
}
