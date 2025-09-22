<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.applyDAOImpl"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Apply"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <title>🌳 Manage Applications</title>
    <%@include file="allCss.jsp"%>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #f1f8e9, #ffffff);
            font-family: 'Segoe UI', Tahoma, sans-serif;
        }
        
                        .navbar {
      background-color: #2e7d32;
    }
        h2 {
            color: #2e7d32;
            font-weight: bold;
        }
        .table {
            background: #fff;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            overflow: hidden;
        }
        .thead-dark th {
            background: #2c3e50 !important;
            text-align: center;
        }
        .btn-sm {
            border-radius: 20px;
            font-weight: 600;
            padding: 5px 12px;
            transition: 0.3s;
        }
        .btn-sm:hover { transform: scale(1.05); }
        .badge { font-size: 14px; }
    </style>
</head>
<body>
<%@include file="navbar.jsp" %>

<div class="container mt-5">
    <h2 class="text-center mb-4"><i class="fas fa-tasks"></i> Manage Permission Requests</h2>

    <div class="table-responsive">
        <table class="table table-bordered table-striped text-center">
            <thead class="thead-dark">
                <tr>
                    <th>ID</th>
                    <th>Applicant Name</th>
                    <th>Email</th>
                    <th>Tree Type</th>
                    <th>Reason</th>
                    <th>Status</th>
                    <th>Submitted Date</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                  applyDAOImpl dao = new applyDAOImpl(DBConnect.getConn());
                  List<Apply> list = dao.getViewApplication();
                  for(Apply app : list ){
                %>
                <tr>
                    <td><%= app.getId() %></td>
                    <td><%= app.getApplicantName() %></td>
                    <td><%= app.getEmail() %></td>
                    <td><%= app.getTreeSpecies() %></td>
                    <td><%= app.getReason() %></td>
                    <td>
                        <% if("Approved".equals(app.getStatus())) { %>
                            <span class="badge badge-success"><i class="fas fa-check-circle"></i> Approved</span>
                        <% } else if("Rejected".equals(app.getStatus())) { %>
                            <span class="badge badge-danger"><i class="fas fa-times-circle"></i> Rejected</span>
                        <% } else { %>
                            <span class="badge badge-warning"><i class="fas fa-hourglass-half"></i> Pending</span>
                        <% } %>
                    </td>
                    <td><%= app.getSubmittedDate() %></td>
<td>
    <a href="<%=request.getContextPath()%>/UpdateStatusServlet?id=<%= app.getId() %>&action=approve" 
       class="btn btn-success btn-sm">
       <i class="fa fa-check"></i> Approve
    </a>

    <a href="<%=request.getContextPath()%>/UpdateStatusServlet?id=<%= app.getId() %>&action=reject" 
       class="btn btn-danger btn-sm">
       <i class="fa fa-times"></i> Reject
    </a>
</td>
                </tr>
                <%
                  } 
                %>
            </tbody>
        </table>
    </div>
</div>

<%@include file="../all_component/footer.jsp" %>
</body>
</html>
