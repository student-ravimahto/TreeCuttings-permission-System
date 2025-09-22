package com.admin.servlet;

import com.DAO.UsersDAOImpl;
import com.DB.DBConnect;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;

@WebServlet("/admin/user-action")
public class UserActionServlet extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        int id = Integer.parseInt(request.getParameter("id"));

        UsersDAOImpl dao = new UsersDAOImpl(DBConnect.getConn());

        if ("block".equals(action)) {
            dao.updateStatus(id, "Blocked");
        } else if ("unblock".equals(action)) {
            dao.updateStatus(id, "Active");
        } else if ("delete".equals(action)) {
            dao.deleteUser(id);
        }

        response.sendRedirect(request.getContextPath() + "/admin/manage-users");
    }
}
