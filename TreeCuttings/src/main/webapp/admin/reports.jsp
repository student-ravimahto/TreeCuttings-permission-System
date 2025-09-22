<%@ page import="java.util.*" %>
<%@ page import="com.DAO.applyDAOImpl" %>
<%@ page import="com.DB.DBConnect" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Reports & Statistics</title>
    <%@include file="allCss.jsp"%>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            background: #f0fff4;
        }
        .navbar {
            background-color: #2e7d32;
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.1);
            transition: transform .2s;
        }
        .card:hover {
            transform: translateY(-5px);
        }
        .stats-title {
            font-weight: bold;
            color: #2e7d32;
            text-align: center;
            margin-bottom: 30px;
        }
        .card h4, .card h2 {
            margin: 0;
        }
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="container mt-5">
    <h2 class="stats-title">📊 Reports & Statistics</h2>

    <%
        // Initialize DAO and fetch stats
        applyDAOImpl dao = new applyDAOImpl(DBConnect.getConn());
        Map<String, Integer> stats = new HashMap<>();
        stats.put("total", dao.getTotalApplications());
        stats.put("approved", dao.getApplicationsByStatus("Approved"));
        stats.put("rejected", dao.getApplicationsByStatus("Rejected"));
        stats.put("pending", dao.getApplicationsByStatus("Pending"));
    %>

    <div class="row text-center">
        <div class="col-md-3 mb-3">
            <div class="card bg-info text-white p-4">
                <h4>Total</h4>
                <h2><%= stats.getOrDefault("total", 0) %></h2>
            </div>
        </div>

        <div class="col-md-3 mb-3">
            <div class="card bg-success text-white p-4">
                <h4>Approved</h4>
                <h2><%= stats.getOrDefault("approved", 0) %></h2>
            </div>
        </div>

        <div class="col-md-3 mb-3">
            <div class="card bg-danger text-white p-4">
                <h4>Rejected</h4>
                <h2><%= stats.getOrDefault("rejected", 0) %></h2>
            </div>
        </div>

        <div class="col-md-3 mb-3">
            <div class="card bg-warning text-dark p-4">
                <h4>Pending</h4>
                <h2><%= stats.getOrDefault("pending", 0) %></h2>
            </div>
        </div>
    </div>
</div>

<%@include file="../all_component/footer.jsp" %>

</body>
</html>
