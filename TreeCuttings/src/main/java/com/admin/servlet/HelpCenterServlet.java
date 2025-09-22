package com.admin.servlet;



import com.DAO.HelpRequestDAOImpl;
import com.DB.DBConnect;
import com.entity.HelpRequest;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;
import java.sql.Connection;

@WebServlet("/help_center")
public class HelpCenterServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		
		
		try {
			
	        String name = req.getParameter("name");
	        String email = req.getParameter("email");
	        String message = req.getParameter("message");
	        
	       // System.out.println(name+" "+email+" "+message+" ");
	        
	        HelpRequest hr = new HelpRequest(name, email, message);

	        Connection conn = DBConnect.getConn();
	        HelpRequestDAOImpl dao = new HelpRequestDAOImpl(conn);

	        boolean f = dao.saveHelpRequest(hr);

	        HttpSession session = req.getSession();

	        if (f) {
	            session.setAttribute("successMsg", "✅ Your request has been submitted successfully!");
	        } else {
	            session.setAttribute("errorMsg", "❌ Something went wrong, please try again.");
	        }

	        resp.sendRedirect("help_center.jsp");
	    
			
		}catch(Exception e) {
			e.printStackTrace();
			
		}
	}
}
		
	


	
	

