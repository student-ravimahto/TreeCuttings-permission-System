<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Manage Users Form</title>
    <%@include file="all_component/allCss.jsp"%>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body { background-color: #e8f5e9; }
        .form-container {
            max-width: 700px;
            margin: 50px auto;
            background: #fff;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0px 4px 10px rgba(0,0,0,0.2);
        }
        h2 { color: #155724; font-weight: bold; margin-bottom: 20px; font-size: 22px; }
        label { font-size: 16px; }
        .form-control-sm { font-size: 14px; padding: 5px 8px; }
        .btn-sm { font-size: 14px; padding: 6px; }
    </style>
</head>
<body>

<%@include file="all_component/navbar.jsp"%>

<div class="form-container">
    <h2 class="text-center">👥 Manage User</h2>
    <form action="ManageUsers" method="post" enctype="multipart/form-data">
        
        <!-- User ID -->
        <div class="form-group">
            <label for="userId">User ID</label>
            <input type="number" id="userId" name="userId" class="form-control form-control-sm" placeholder="Enter User ID" required>
        </div>

        <!-- Full Name -->
        <div class="form-group">
            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" class="form-control form-control-sm" placeholder="Enter Full Name" required>
        </div>

        <!-- Email -->
        <div class="form-group">
            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" class="form-control form-control-sm" placeholder="Enter Email" required>
        </div>

        <!-- Role -->
        <div class="form-group">
            <label for="role">Role</label>
            <select id="role" name="role" class="form-control form-control-sm">
                <option value="Applicant">Applicant</option>
                <option value="Admin">Admin</option>
                <option value="Officer">Officer</option>
            </select>
        </div>

        <!-- Status -->
        <div class="form-group">
            <label for="status">Account Status</label>
            <select id="status" name="status" class="form-control form-control-sm">
                <option value="Active">Active</option>
                <option value="Suspended">Suspended</option>
            </select>
        </div>

        <button type="submit" class="btn btn-success btn-sm btn-block">✅ Save User</button>
    </form>
</div>


</body>
</html>
