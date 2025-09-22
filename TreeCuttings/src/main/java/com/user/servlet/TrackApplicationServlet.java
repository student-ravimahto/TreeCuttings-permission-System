package com.user.servlet;

import com.DAO.applyDAOImpl;
import com.DB.DBConnect;
import com.entity.Apply;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/track")
public class TrackApplicationServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");

        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("message", "Please provide a valid Email Address.");
            request.getRequestDispatcher("track.jsp").forward(request, response);
            return;
        }

        try {
            applyDAOImpl dao = new applyDAOImpl(DBConnect.getConn());
            Apply app = dao.getApplicationByEmail(email.trim());

            if (app == null) {
                request.setAttribute("message", "❌ No application found for Email: " + email);
            } else {
                request.setAttribute("application", app);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("message", "⚠ Server error while fetching application.");
        }

        request.getRequestDispatcher("track.jsp").forward(request, response);
    }
}
