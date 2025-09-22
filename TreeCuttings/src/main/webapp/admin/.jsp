<%@ page import="java.util.*" %>
<%@ page import="java.util.Map" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Reports & Statistics</title>
     <%@include file="allCss.jsp"%>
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
    </style>
</head>
<body>

<%@ include file="navbar.jsp" %>

<div class="container mt-5">
    <h2 class="stats-title">📊 Reports & Statistics</h2>

    <%
        Map<String, Integer> stats = (Map<String, Integer>) request.getAttribute("stats");
        if (stats == null) {
            stats = new HashMap<>();
            stats.put("total", 0);
            stats.put("approved", 0);
            stats.put("rejected", 0);
            stats.put("pending", 0);
        }
    %>

    <div class="row text-center">
        <div class="col-md-3">
            <div class="card bg-info text-white">
                <div class="card-body">
                    <h4>Total</h4>
                    <h2><%= stats.getOrDefault("total", 0) %></h2>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card bg-success text-white">
                <div class="card-body">
                    <h4>Approved</h4>
                    <h2><%= stats.getOrDefault("approved", 0) %></h2>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card bg-danger text-white">
                <div class="card-body">
                    <h4>Rejected</h4>
                    <h2><%= stats.getOrDefault("rejected", 0) %></h2>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card bg-warning text-dark">
                <div class="card-body">
                    <h4>Pending</h4>
                    <h2><%= stats.getOrDefault("pending", 0) %></h2>
                </div>
            </div>
        </div>
    </div>
</div>

<%@include file="../all_component/footer.jsp" %>

</body>
</html>
