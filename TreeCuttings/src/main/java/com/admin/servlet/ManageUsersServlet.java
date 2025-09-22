package com.admin.servlet;





import com.DAO.UsersDAOImpl;
import com.DB.DBConnect;
import com.entity.Users;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import java.io.IOException;
import java.util.List;

@WebServlet("/admin/manage-users")
public class ManageUsersServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        UsersDAOImpl dao = new UsersDAOImpl(DBConnect.getConn());
        List<Users> users = dao.getAll();

        request.setAttribute("users", users);
        request.getRequestDispatcher("/admin/manage_users.jsp").forward(request, response);
    }
}
