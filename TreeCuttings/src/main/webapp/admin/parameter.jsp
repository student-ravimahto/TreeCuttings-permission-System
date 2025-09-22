<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add System Parameter - Tree Cutting System</title>
     <%@include file="allCss.jsp"%>
         <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" rel="stylesheet">
        <style>
        body {
            background-color: #f0fff0;  /* 🌿 Light mint green background */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        h2 {
            color: #2c3e50;
            font-weight: bold;
        }

        .table {
            background-color: white;  /* keep table readable */
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            border-radius: 8px;
            overflow: hidden;
        }

        .thead-dark th {
            background-color: #2c3e50 !important;
        }
                      .navbar {
      background-color: #2e7d32;
    }
        
        
        
    </style>
    
</head>
<body>
<%@include file="navbar.jsp" %>
<div class="container mt-5">
    <div class="card shadow p-5">
        <h3 class="text-center text-primary mb-3">
            <i class="fa-solid fa-gear"></i> Add System Parameter
        </h3>
       <form action="parameter" method="post" enctype="multipart/form-data">
            
            <!-- Parameter Name -->
            <div class="form-group">
                <label for="parameterName">Parameter Name</label>
                <input type="text" id="parameterName" name="parameterName" 
                       class="form-control" placeholder="Enter parameter name" required>
            </div>

            <!-- Parameter Value -->
            <div class="form-group">
                <label for="parameterValue">Parameter Value</label>
                <input type="text" id="parameterValue" name="parameterValue" 
                       class="form-control" placeholder="Enter parameter value" required>
            </div>

            <!-- Save Button -->
            <button type="submit" class="btn btn-success btn-block mt-3">💾 Save Parameter</button>
            <a href="home.jsp" class="btn btn-secondary btn-block">Back to Settings</a>
        </form>
    </div>
</div>
<%@include file="../all_component/footer.jsp" %>
</body>
</html>
