<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.applyDAOImpl"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Apply"%>

<!DOCTYPE html>
<html>
<head>
    <title>View Applications</title>
    <%@include file="all_component/allCss.jsp"%>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>

    <!-- Bootstrap 4 CSS -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <!-- â Font Awesome for icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background-color: #f0fff0;  /* ð¿ Light mint green background */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        h2 {
            color: #2c3e50;
            font-weight: bold;
        }

        .table {
            background-color: white;  /* keep table readable */
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
        }

        .navbar {
            background-color: #2e7d32;
        }

        .thead-dark th {
            background-color: #2c3e50 !important;
        }
    </style>
</head>
<body>

<%@include file="all_component/navbar.jsp" %>

<div class="container mt-5">
    <!-- â Tree Icon from Font Awesome -->
    <h2 class="mb-4 text-center">
        <i class="fa-solid fa-tree text-success"></i> Tree Cutting Permission Applications
    </h2>

    <table class="table table-bordered table-striped">
        <thead class="thead-dark">
            <tr>
                <th>ID</th>
                <th>Applicant Name</th>
                <th>Tree Type</th>
                <th>Reason</th>
                <th>Status</th>
                <th>Submitted Date</th>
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
                <td><%= app.getTreeSpecies() %></td>
                <td><%= app.getReason() %></td>
                <td>
                    <span class="badge badge-success"><%= app.getStatus() %></span>
                </td>
                <td><%= app.getSubmittedDate() %></td>
            </tr>
            <%
              } 
            %>
        </tbody>
    </table>
</div>

<%@include file="all_component/footer.jsp" %>

<!-- Bootstrap JS + dependencies -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
