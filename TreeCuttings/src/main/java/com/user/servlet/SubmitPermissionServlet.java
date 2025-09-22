package com.user.servlet;

import java.io.File;

import java.io.IOException;

import com.DAO.ApplyDAO;

import com.DAO.applyDAOImpl;
import com.DB.DBConnect;
import com.entity.Apply;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;     // ✅ FIXED: Class name capitalized
import jakarta.servlet.http.Part;


@WebServlet("/appliction")
@MultipartConfig
public class SubmitPermissionServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String applicantType = request.getParameter("applicantType");
        String applicantName = request.getParameter("applicantName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String treeSpecies = request.getParameter("treeSpecies");
        int treeCount = Integer.parseInt(request.getParameter("treeCount"));
        String location = request.getParameter("location");
        String reason = request.getParameter("reason");

        // Handle file upload
        Part filePart = request.getPart("documents");
        String fileName = filePart.getSubmittedFileName();
        String uploadPath = getServletContext().getRealPath("") + "documents";
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        String fullPath = uploadPath + File.separator + fileName;
        filePart.write(fullPath);

        String documentPath = "documents/" + fileName;

        // ✅ Create Apply object
        Apply app = new Apply();
        app.setApplicantType(applicantType);
        app.setApplicantName(applicantName);
        app.setEmail(email);
        app.setPhone(phone);
        app.setTreeSpecies(treeSpecies);
        app.setTreeCount(treeCount);
        app.setLocation(location);
        app.setReason(reason);
        app.setDocumentPath(documentPath);

        // ✅ Use correct DAO implementation
        ApplyDAO dao = new applyDAOImpl(DBConnect.getConn());
        boolean success = dao.submitApplication(app);

        if (success) {
            request.getSession().setAttribute("succMsg", "Application submitted successfully!");
        } else {
            request.getSession().setAttribute("failedMsg", "Something went wrong. Please try again.");
        }

        response.sendRedirect("appliction.jsp"); // ✅ Rename back to your correct page
    }
}
