<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<%@page import="com.DAO.inspectionDAOImpl"%>
<%@page import="com.DB.DBConnect"%>
<%@page import="java.util.*"%>
<%@page import="com.entity.Inspection"%>
<html>
<head>
    <title>Inspection Requests</title>
     <%@include file="all_component/allCss.jsp"%>
         <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    
    <style>
             .navbar {
      background-color: #2e7d32;
    }
    
     body {
            background:  #e8f5e9;
            font-family: 'Segoe UI', sans-serif;
        }
    
    </style>
    
</head>

<body>
<%@include file="all_component/navbar.jsp" %>
<div class="container mt-5">
    <h2 class="mb-4 text-center"> <i class="fa-solid fa-user-police-tie-hair-long"></i> Scheduled Inspections</h2>
    <table class="table table-bordered">
        <thead class="thead-dark">
            <tr>
                <th>ID</th>
                <th>Application ID</th>
                <th>Officer</th>
                <th>Date</th>
                <th>Status</th>
                <th>Remarks</th>
            </tr>
        </thead>
        <tbody>
        <%
            inspectionDAOImpl dao = new inspectionDAOImpl(DBConnect.getConn());
            List<Inspection> list = dao.addInspection();
            for (Inspection insp : list) {
        %>
            <tr>
                <td><%= insp.getId() %></td>
                <td><%= insp.getApplicationId() %></td>
                <td><%= insp.getOfficerName() %></td>
                <td><%= insp.getInspectionDate() %></td>
                <td><span class="badge badge-info"><%= insp.getStatus() %></span></td>
                <td><%= insp.getRemarks() %></td>
            </tr>
        <% } %>
        </tbody>
    </table>
</div>
<%@include file="../all_component/footer.jsp" %>
</body>
</html>
