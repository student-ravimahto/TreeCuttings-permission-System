package com.admin.servlet;

import com.DAO.applyDAOImpl;
import com.DB.DBConnect;
import java.io.IOException;
import jakarta.servlet.*;   // ✅ use jakarta for Tomcat 10+
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/UpdateStatusServlet")
public class UpdateStatusServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String id = request.getParameter("id");
            String action = request.getParameter("action");

            String status = "";
            if ("approve".equalsIgnoreCase(action)) {
                status = "Approved";
            } else if ("reject".equalsIgnoreCase(action)) {
                status = "Rejected";
            }

            applyDAOImpl dao = new applyDAOImpl(DBConnect.getConn());
            boolean updated = dao.updateStatus(Integer.parseInt(id), status);

            if (updated) {
                request.getSession().setAttribute("successMsg", "✅ Status updated successfully!");
            } else {
                request.getSession().setAttribute("errorMsg", "❌ Failed to update status.");
            }

            response.sendRedirect(request.getContextPath() + "/admin/approve_reject.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            request.getSession().setAttribute("errorMsg", "⚠ Something went wrong!");
            response.sendRedirect(request.getContextPath() + "/admin/approve_reject.jsp");
        }
    }
}
