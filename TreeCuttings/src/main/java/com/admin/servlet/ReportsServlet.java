package com.admin.servlet;

import com.DAO.applyDAOImpl;
import com.DB.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

@WebServlet("/admin/reports")   // ✅ clean URL, no spaces
public class ReportsServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            applyDAOImpl dao = new applyDAOImpl(DBConnect.getConn());

            Map<String, Integer> stats = new HashMap<>();
            stats.put("total", dao.getTotalApplications());
            stats.put("approved", dao.getApplicationsByStatus("Approved"));
            stats.put("rejected", dao.getApplicationsByStatus("Rejected"));
            stats.put("pending", dao.getApplicationsByStatus("Pending"));

            request.setAttribute("stats", stats);

        } catch (Exception e) {
            e.printStackTrace();

            Map<String, Integer> stats = new HashMap<>();
            stats.put("total", 0);
            stats.put("approved", 0);
            stats.put("rejected", 0);
            stats.put("pending", 0);

            request.setAttribute("stats", stats);
            request.setAttribute("errorMsg", "⚠ Could not load statistics. Please try again.");
        }

        // ✅ forward to JSP
        request.getRequestDispatcher("reports.jsp").forward(request, response);
    }
}
