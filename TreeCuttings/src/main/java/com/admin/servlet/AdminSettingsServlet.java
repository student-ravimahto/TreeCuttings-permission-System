package com.admin.servlet;



import com.DAO.SettingsDAOImpl;
import com.DB.DBConnect;
import com.entity.Settings;


import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/parameter")
@MultipartConfig
public class AdminSettingsServlet extends HttpServlet {
    private SettingsDAOImpl dao;

    @Override
    public void init() {
        dao = new SettingsDAOImpl(DBConnect.getConn());
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idStr = req.getParameter("id");
        String name = req.getParameter("parameterName");
        String value = req.getParameter("parameterValue");

        boolean result = false;

        try {
            if (idStr != null && !idStr.isEmpty()) {
                // 🔹 Update existing
                int id = Integer.parseInt(idStr);
                result = dao.update(id, value);
            } else {
                // 🔹 Insert new
                Settings s = new Settings();
                s.setParameterName(name);
                s.setParameterValue(value);
                result = dao.insert(s);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        if (result) {
            resp.sendRedirect("parameter.jsp?msg=Saved successfully");
        } else {
            resp.sendRedirect("admin/settings.jsp?msg=Failed to save");
        }
    }
}

