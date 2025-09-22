package com.admin.servlet;
import com.DAO.inspectionDAOImpl;


import com.DB.DBConnect;
import com.entity.Inspection;

import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet("/admin/schedule_inspection")
@MultipartConfig
public class ScheduleInspectionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            int applicationId = Integer.parseInt(req.getParameter("applicationId"));
            String officerName = req.getParameter("officerName");
            String dateStr = req.getParameter("inspectionDate");
            String remarks = req.getParameter("remarks");

            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
            java.util.Date date = sdf.parse(dateStr);

            Inspection insp = new Inspection();
            insp.setApplicationId(applicationId);
            insp.setOfficerName(officerName);
            insp.setInspectionDate(date);
            insp.setStatus("Scheduled");
            insp.setRemarks(remarks);

            inspectionDAOImpl dao = new inspectionDAOImpl(DBConnect.getConn());
            boolean f = dao.scheduleInspection(insp);

            if (f) {
                resp.sendRedirect("view_inspections.jsp?msg=success");
            } else {
                resp.sendRedirect("schedule_inspection.jsp?msg=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}