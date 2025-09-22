<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Notices & Updates</title>
  <%@include file="all_component/allCss.jsp"%>
      <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body {
      background: #e8f5e9;
      font-family: 'Segoe UI', sans-serif;
    }
    
    
    .notice-section {
      max-width: 900px;
      margin: 50px auto;
    }
    .notice-card {
      border-left: 6px solid #2e7d32;
      transition: transform 0.3s ease, box-shadow 0.3s ease;
    }
    .notice-card:hover {
      transform: translateY(-5px);
      box-shadow: 0px 8px 20px rgba(0,0,0,0.15);
    }
    .notice-icon {
      font-size: 22px;
      margin-right: 10px;
    }
    .notice-date {
      font-size: 13px;
      color: #777;
    }
    .section-title {
      text-align: center;
      margin-bottom: 30px;
    }
    .section-title h2 {
      font-weight: bold;
      color: #2e7d32;
    }
    .section-title p {
      color: #555;
    }
    
    
  </style>
</head>
<body>
<%@include file="all_component/navbar.jsp"%>
  <!-- Notices & Updates Section -->
  <div class="container notice-section">
    <div class="section-title">
      <h2>📢 Notices & Updates</h2>
      <p>Stay informed with the latest announcements from the Forest Department</p>
    </div>

    <!-- Notice 1 -->
    <div class="card mb-3 notice-card">
      <div class="card-body">
        <h5 class="card-title">
          <span class="notice-icon">🌳</span> New Tree Cutting Guidelines Released
        </h5>
        <p class="card-text">
          Updated rules regarding tree cutting permissions have been published. Please review before applying.
        </p>
        <p class="notice-date">📅 Dated: Sept 15, 2025</p>
      </div>
    </div>

    <!-- Notice 2 -->
    <div class="card mb-3 notice-card">
      <div class="card-body">
        <h5 class="card-title">
          <span class="notice-icon">📝</span> Application Deadline Extended
        </h5>
        <p class="card-text">
          The last date to submit applications has been extended till <strong>Oct 15, 2025</strong>.
        </p>
        <p class="notice-date">📅 Dated: Sept 12, 2025</p>
      </div>
    </div>

    <!-- Notice 3 -->
    <div class="card mb-3 notice-card">
      <div class="card-body">
        <h5 class="card-title">
          <span class="notice-icon">⚠️</span> Warning Against Unauthorized Cutting
        </h5>
        <p class="card-text">
          Any tree cutting without permission will result in penalties under the Forest Protection Act.
        </p>
        <p class="notice-date">📅 Dated: Sept 10, 2025</p>
      </div>
    </div>

    <!-- Notice 4 -->
    <div class="card mb-3 notice-card">
      <div class="card-body">
        <h5 class="card-title">
          <span class="notice-icon">✅</span> Online Tracking Introduced
        </h5>
        <p class="card-text">
          Applicants can now check their permission status online via the Track Application portal.
        </p>
        <p class="notice-date">📅 Dated: Sept 8, 2025</p>
      </div>
    </div>

  </div>
<%@include file="all_component/footer.jsp" %>
</body>
</html>
