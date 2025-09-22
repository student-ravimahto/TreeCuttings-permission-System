<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>

<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.applyDAOImpl"%>
<%@page import="com.entity.Apply"%>

<!DOCTYPE html>
<html>
<head>
    <title>🌳 Track Application by Email - Tree Cutting System</title>
    <%@include file="all_component/allCss.jsp"%>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #e8f5e9, #ffffff);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .card {
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
            border: none;
            padding: 40px;
            max-width: 700px;
            margin: auto;
        }
        h2 {
            font-weight: bold;
            color: #1b5e20;
        }
        .btn-custom {
            border-radius: 30px;
            font-weight: 600;
            background: #2e7d32;
            border: none;
            transition: 0.3s;
        }
        .btn-custom:hover {
            background: #1b5e20;
            transform: scale(1.05);
        }
        .status-box {
            margin-top: 30px;
            padding: 30px;
            border-radius: 15px;
            background: #ffffff;
            box-shadow: 0 6px 20px rgba(0,0,0,0.1);
            text-align: center;
        }
        .timeline {
            display: flex;
            justify-content: space-between;
            margin-top: 30px;
            position: relative;
        }
        .timeline::before {
            content: "";
            position: absolute;
            top: 20px;
            left: 0;
            right: 0;
            height: 4px;
            background: #c8e6c9;
            z-index: 1;
        }
        .step {
            text-align: center;
            position: relative;
            z-index: 2;
        }
        .step .circle {
            width: 50px;
            height: 50px;
            background: #c8e6c9;
            border-radius: 50%;
            line-height: 50px;
            color: white;
            margin: auto;
            font-size: 22px;
            transition: 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .step.active .circle {
            background: #2e7d32;
            box-shadow: 0 0 15px rgba(46,125,50,0.8);
        }
        .step p {
            margin-top: 8px;
            font-size: 14px;
            font-weight: 500;
        }
        .status-icon {
            font-size: 50px;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
<%@include file="all_component/navbar.jsp" %>

<div class="container mt-5">
    <div class="card">
        <h2 class="text-center mb-4">
            <i class="fa-solid fa-envelope-circle-check text-success"></i> Track Your Application by Email
        </h2>
        
        <!-- Search Form -->
        <form action="" method="get" class="mb-4">
            <div class="input-group">
                <input type="email" name="email" class="form-control" placeholder="📧 Enter your Email..." required>
                <div class="input-group-append">
                    <button type="submit" class="btn btn-custom text-white">
                        <i class="fa-solid fa-magnifying-glass"></i> Check Status
                    </button>
                </div>
            </div>
        </form>

        <%
            String email = request.getParameter("email");
            if(email != null && !email.trim().isEmpty()){
                applyDAOImpl dao = new applyDAOImpl(DBConnect.getConn());
                Apply app = dao.getApplicationByEmail(email.trim());
                if(app != null){
        %>
        <!-- Status Result -->
        <div class="status-box">
            <div class="status-icon">📄</div>
            <h4><b>Application Details</b></h4>
            <p><b>ID:</b> <%= app.getId() %></p>
            <p><b>Name:</b> <%= app.getApplicantName() %></p>
            <p><b>Email:</b> <%= app.getEmail() %></p>
            <p><b>Tree Type:</b> <%= app.getTreeSpecies() %></p>
            <p><b>Reason:</b> <%= app.getReason() %></p>
            <p><b>Submitted On:</b> <%= app.getSubmittedDate() %></p>
            <h5>Status: 
                <span class="badge badge-<%= app.getStatus().equalsIgnoreCase("Approved") ? "success" : 
                                              app.getStatus().equalsIgnoreCase("Rejected") ? "danger" : "warning" %>">
                    <%= app.getStatus() %>
                </span>
            </h5>

            <!-- Timeline -->
            <div class="timeline mt-4">
                <div class="step <%= app.getStatus().equalsIgnoreCase("Pending") || app.getStatus().equalsIgnoreCase("Approved") || app.getStatus().equalsIgnoreCase("Rejected") ? "active" : "" %>">
                    <div class="circle"><i class="fa-solid fa-file"></i></div>
                    <p>Submitted</p>
                </div>
                <div class="step <%= app.getStatus().equalsIgnoreCase("Approved") || app.getStatus().equalsIgnoreCase("Rejected") ? "active" : "" %>">
                    <div class="circle"><i class="fa-solid fa-spinner"></i></div>
                    <p>Under Review</p>
                </div>
                <div class="step <%= app.getStatus().equalsIgnoreCase("Approved") ? "active" : "" %>">
                    <div class="circle"><i class="fa-solid fa-circle-check"></i></div>
                    <p>Approved</p>
                </div>
                <div class="step <%= app.getStatus().equalsIgnoreCase("Rejected") ? "active" : "" %>">
                    <div class="circle"><i class="fa-solid fa-circle-xmark"></i></div>
                    <p>Rejected</p>
                </div>
            </div>
        </div>
        <%
                } else {
        %>
        <div class="alert alert-danger text-center mt-3">❌ No application found with email <%= email %></div>
        <%
                }
            }
        %>
    </div>
</div>

<%@include file="../all_component/footer.jsp" %>
</body>
</html>
