<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <title>Schedule Inspection</title>
     <%@include file="allCss.jsp"%>
         <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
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
    </style>
</head>
<body>
<%@include file="navbar.jsp" %>
<div class="container mt-5">
    <h2 class="mb-4">📝 Schedule Tree Inspection</h2>
   <form action="schedule_inspection" method="post" enctype="multipart/form-data">
        <div class="form-group">
            <label>Application ID</label>
            <input type="number" name="applicationId" class="form-control" required>
        </div>
        <div class="form-group">
            <label>Officer Name</label>
            <input type="text" name="officerName" class="form-control" required>
        </div>
        <div class="form-group">
            <label>Inspection Date</label>
            <input type="date" name="inspectionDate" class="form-control" required>
        </div>
        <div class="form-group">
            <label>Remarks</label>
            <textarea name="remarks" class="form-control"></textarea>
        </div>
        <button type="submit" class="btn btn-success">Schedule</button>
    </form>
</div>
<%@include file="../all_component/footer.jsp" %>
</body>
</html>
