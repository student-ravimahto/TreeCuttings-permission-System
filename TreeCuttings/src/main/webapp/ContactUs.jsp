<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>



<!DOCTYPE html>
<html>
<head>
    <title>🌳 Contact Us - Tree Cutting System</title>
    <%@include file="all_component/allCss.jsp"%>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body, html {
        
            margin: 0;
            padding: 0;
            height: 100%;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #e0f7fa, #e8f5e9);
        }
        .contact-section {
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
            height: 100vh;
            padding: 50px 20px;
            background: linear-gradient(to bottom right, #e8f5e9, #ffffff);
            border-top: 12px solid #2e7d32;
            box-shadow: inset 0 0 50px rgba(0, 0, 0, 0.05);
        }
        .contact-section h2 {
            color: #2e7d32;
            font-size: 3rem;
            font-weight: 800;
            margin-bottom: 25px;
            border-bottom: 5px solid #4caf50;
            display: inline-block;
            padding-bottom: 10px;
        }
        .contact-section h2 i {
            margin-right: 12px;
            color: #4caf50;
            animation: bounce 1.5s infinite;
        }
        @keyframes bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }
        .contact-info p {
            margin: 15px 0;
            font-size: 1.3rem;
            color: #444;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: transform 0.3s;
        }
        .contact-info p:hover {
            transform: scale(1.05);
        }
        .contact-info i {
            color: #2e7d32;
            font-size: 1.5rem;
        }
        .contact-quote {
            margin-top: 40px;
            font-size: 1.5rem;
            font-style: italic;
            color: #1b5e20;
        }
        .contact-quote i {
            color: #4caf50;
        }
        @media (max-width: 768px) {
            .contact-section h2 { font-size: 2.2rem; }
            .contact-info p { font-size: 1.1rem; }
            .contact-quote { font-size: 1.2rem; }
        }
        
                   .navbar {
      background-color: #2e7d32;
    
    </style>
</head>
<body>

<%@include file="all_component/navbar.jsp"%>

<div class="contact-section">
    <h2><i class="fas fa-tree"></i>Contact Us</h2>
    
    <div class="contact-info">
        <p><i class="fas fa-map-marker-alt"></i> Forest Department Office, Green Valley Road, City</p>
        <p><i class="fas fa-phone-alt"></i> +91 98765 43210</p>
        <p><i class="fas fa-envelope"></i> support@treepermission.gov.in</p>
    </div>

    <div class="contact-quote">
        "Preserve Nature, Protect the Future <i class="fas fa-leaf"></i>"
    </div>
</div>

<%@include file="all_component/footer.jsp"%>
</body>
</html>
