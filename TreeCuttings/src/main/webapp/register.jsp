<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Create Account</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body {
            background: #e8f5e9;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        .register-container {
            background: #ffffff;
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.25);
            max-width: 500px;
            margin: 60px auto;
        }
        .register-container h2 {
            font-weight: bold;
            color: #333;
            margin-bottom: 20px;
            text-align: center;
        }
        .form-control {
            border-radius: 12px;
        }
        .btn-custom {
            background: #007bff;
            border: none;
            border-radius: 12px;
            color: #fff;
            padding: 10px 20px;
            transition: all 0.3s ease;
        }
        .btn-custom:hover {
            background: #0056b3;
            transform: translateY(-2px);
        }
        .avatar {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            margin: 0 auto 20px auto;
            display: block;
        }
        .terms {
            font-size: 14px;
        }
    </style>
</head>
<body>
<div class="register-container">
    <img src="https://cdn-icons-png.flaticon.com/512/2922/2922510.png" alt="User Avatar" class="avatar">
    <h2>Create Your Account</h2>
    
    <c:if test="${not empty succMsg }">
<p class="text-center text-success">${succMsg }</p> 
<c:remove var="succMsg" scope="session"/>
</c:if>

<c:if test="${not empty failedMsg }">
<p class="text-center text-danger">${failedMsg }</p> 
<c:remove var="failedMsg" scope="session"/>
</c:if>

    <form action="register" method="post">
        <div class="form-group">
            <label for="fname">Full Name</label>
            <input type="text" id="fname" name="fname" class="form-control" placeholder="Enter your full name" required>
        </div>

        <div class="form-group">
            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" class="form-control" placeholder="Enter your email" required>
        </div>

        <div class="form-group">
            <label for="phno">Phone Number</label>
            <input type="text" id="phno" name="phno" class="form-control" placeholder="Enter your phone number" required>
        </div>

        <div class="form-group">
            <label for="password">Create Password</label>
            <input type="password" id="password" name="password" class="form-control" placeholder="Enter password" required>
        </div>

        <div class="form-check mb-3">
            <input type="checkbox" id="check" name="check" class="form-check-input" required>
            <label for="check" class="form-check-label terms">
                I agree to the <a href="#">Terms & Conditions</a>
            </label>
        </div>

        <button type="submit" class="btn btn-custom btn-block">🚀 Create Account</button>

        <p class="mt-3 text-center">
            Already have an account? <a href="login.jsp">Login here</a>
        </p>
    </form>
</div>
</body>
</html>
