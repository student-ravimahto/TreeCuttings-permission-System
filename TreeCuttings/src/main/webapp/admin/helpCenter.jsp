<%@page import="com.DAO.HelpRequestDAOImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<%@ page import="java.util.*,com.entity.HelpRequest,com.DAO.HelpRequestDAO,com.DB.DBConnect" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Help Requests - Tree Cutting System</title>
    <%@include file="allCss.jsp"%>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    
    <style>
        body {
            background:  #e8f5e9;
            font-family: 'Segoe UI', sans-serif;
        }
        .help-table-wrapper {
            max-width: 1200px;
            margin: 40px auto;
            background: #ffffff;
            padding: 25px;
            border-radius: 16px;
            box-shadow: 0 6px 18px rgba(0,0,0,0.1);
        }
        .help-table-wrapper h2 {
            text-align: center;
            color: #2e7d32;
            margin-bottom: 25px;
            font-weight: bold;
        }
        table {
            width: 100%;
            border-collapse: collapse;
        }
        thead {
            background: #2e7d32;
            color: #fff;
        }
        th, td {
            padding: 12px;
            text-align: center;
            border-bottom: 1px solid #ddd;
        }
        tr:hover {
            background: #f1f8e9;
        }
        
            .navbar {
      background-color: #2e7d32;
    }
        .no-data {
            text-align: center;
            color: #999;
            font-size: 1.1rem;
            margin-top: 20px;
        }
    </style>
</head>
<body>



<%@include file="navbar.jsp" %>

<div class="help-table-wrapper">
    <h2>📋 User Help Requests</h2>

    <%
    HelpRequestDAOImpl dao = new HelpRequestDAOImpl(DBConnect.getConn());
        
        List<HelpRequest> list = dao.getAllRequests();

        if (list != null && !list.isEmpty()) {
    %>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>User Name</th>
                <th>Email</th>
                <th>Message</th>
                <th>Date Submitted</th>
            </tr>
        </thead>
        <tbody>
            <%
                for (HelpRequest req : list) {
            %>
            <tr>
                <td><%= req.getId() %></td>
                <td><%= req.getName() %></td>
                <td><%= req.getEmail() %></td>
                <td><%= req.getMessage() %></td>
                <td><%= req.getCreatedAt() %></td>
            </tr>
            <% } %>
        </tbody>
    </table>
    <%
        } else {
    %>
        <p class="no-data">🚫 No Help Requests Found</p>
    <%
        }
    %>
</div>
<%@include file="../all_component/footer.jsp" %>
</body>
</html>
