<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Forest Officer Dashboard</title>
  <%@include file="allCss.jsp" %>
      <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Bootstrap 4 CSS -->
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

  <style>
    body {
      background-color: #e8f5e9;
    }

    .navbar {
      background-color: #2e7d32;
    }

    .navbar-brand, .nav-link, .logout-btn {
      color: #fff !important;
    }

    .card {
      border-left: 6px solid #2e7d32;
      transition: 0.3s;
    }

    .card:hover {
      box-shadow: 0 0 10px rgba(0, 100, 0, 0.3);
    }

    .card-title {
      font-weight: bold;
      color: #2e7d32;
    }

    .dashboard-heading {
      font-weight: bold;
      color: #1b5e20;
    }

    .logout-btn {
      background-color: #c62828;
      border: none;
    }
  </style>
</head>
<body>
<%@include file="navbar.jsp" %>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg container my-2 ">
    <a class="navbar-brand container justify-content-center font-weight-bold " href="#"> <i class="fa-solid fa-tree"></i>  Forest Officer Admin</a>
    <div class="ml-auto">
      
    </div>
  </nav>

  <div class="container my-5">
    <h2 class="text-center dashboard-heading mb-4">Welcome, Forest Officer</h2>

    <div class="row">
      <!-- Card 1 -->
      <div class="col-md-4 mb-4">
        <div class="card p-3">
          <h5 class="card-title"> View Applications</h5>
          <p class="card-text">Review all incoming tree cutting permission requests.</p>
          <a href="View Applications.jsp" class="btn btn-success btn-sm">Open</a>
        </div>
      </div>

      <!-- Card 2 -->
      <div class="col-md-4 mb-4">
        <div class="card p-3">
          <h5 class="card-title"> Approve / Reject Requests</h5>
          <p class="card-text">Manage permission status for tree cutting applications.</p>
          <a href="approve_reject.jsp" class="btn btn-success btn-sm">Manage</a>
        </div>
      </div>

      <!-- Card 3 -->
      <div class="col-md-4 mb-4">
        <div class="card p-3">
          <h5 class="card-title"> Reports & Statistics</h5>
          <p class="card-text">View application stats, approvals, and rejections.</p>
          <a href="reports.jsp" class="btn btn-success btn-sm">View</a>
        </div>
      </div>

      <!-- Card 4 -->
      <div class="col-md-4 mb-4">
        <div class="card p-3">
          <h5 class="card-title"> Manage Users</h5>
          <p class="card-text">Manage registered applicants and user permissions.</p>
          <a href="Manage Users.jsp" class="btn btn-success btn-sm">Users</a>
        </div>
      </div>

      <!-- Card 5 -->
      <div class="col-md-4 mb-4">
        <div class="card p-3">
          <h5 class="card-title"> Inspection Requests</h5>
          <p class="card-text">Schedule and assign officers for tree site inspections.</p>
          <a href="schedule_inspection.jsp" class="btn btn-success btn-sm">Schedule</a>
        </div>
      </div>

      <!-- Card 6 -->
      <div class="col-md-4 mb-4">
        <div class="card p-3">
          <h5 class="card-title"> Settings</h5>
          <p class="card-text">Configure system parameters and application rules.</p>
          <a href="admin_settings.jsp" class="btn btn-success btn-sm">Settings</a>
        </div>
      </div>
    </div>
  </div>

  <!-- Bootstrap 4 JS -->
  <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
  
<%@include file="../all_component/footer.jsp" %>
</body>
</html>
