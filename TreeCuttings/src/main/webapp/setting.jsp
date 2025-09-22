<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>About User</title>
<%@include file="all_component/allCss.jsp"%>
    <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
<style>
    body {
        margin: 0;
        padding: 0;
        
        background-size: cover;
        font-family: 'Segoe UI', sans-serif;
    }

    .overlay {
        background-color: #e8f5e9;
        min-height: 100vh;
        padding-top: 70px;
    }

  

    .card {
        border: none;
        border-radius: 15px;
        color: #fff;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .card:hover {
        transform: translateY(-8px);
        box-shadow: 0px 8px 20px rgba(0,0,0,0.2);
    }

    /* Unique background colors for each card */
    .card-apply {
        background: linear-gradient(135deg, #66bb6a, #388e3c);
    }
    .card-inspection {
        background: linear-gradient(135deg, #42a5f5, #1565c0);
    }
    .card-edit {
        background: linear-gradient(135deg, #ffb74d, #f57c00);
    }
    .card-nature {
        background: linear-gradient(135deg, #81c784, #2e7d32);
    }
    .card-help {
        background: linear-gradient(135deg, #e57373, #c62828);
    }

    .card i {
        margin-bottom: 15px;
    }

    .card h4 {
        font-weight: bold;
    }

    footer {
        background-color: #1b5e20;
        color: white;
        text-align: center;
        padding: 15px 0;
        margin-top: 40px;
    }
    
    
    
</style>
</head>

<c:if test="${empty userobj }">
    <c:redirect url="login.jsp"/>
</c:if>

<%@include file="all_component/navbar.jsp"%>

<div class="overlay">
    <div class="container">
        <h3 class="text-center mt-3">Hello, ${userobj.name} 🌿</h3>
        
        <!-- Row with proper spacing -->
        <div class="row">
            
            <!-- Apply Application -->
            <div class="col-md-4 mb-4">
                <a href="appliction.jsp" style="text-decoration:none;">
                    <div class="card card-apply text-center p-4 h-100">
                        <i class="fa-solid fa-file-signature fa-3x 8"></i>
                        <h4>Apply Application</h4>
                        <p>Submit your tree cutting request</p>
                    </div>
                </a>
            </div>

            <!-- Schedule Inspection -->
            <div class="col-md-4 mb-4">
                <a href="view_inspections.jsp" style="text-decoration:none;">
                    <div class="card card-inspection text-center p-4 h-100">
                        <i class="fa-solid fa-user-tie fa-3x"></i>
                        <h4>Schedule Inspection</h4>
                        <p>Book inspection date with officer</p>
                    </div>
                </a>
            </div>

            <!-- Edit Profile -->
            <div class="col-md-4 mb-4">
                <a href="Edit_profile.jsp" style="text-decoration:none;">
                    <div class="card card-edit text-center p-4 h-100">
                        <i class="fa-solid fa-pen-to-square fa-3x"></i>
                        <h4>Edit Profile</h4>
                        <p>Update your personal details</p>
                    </div>
                </a>
            </div>

            <!-- Preserve Nature -->
            <div class="col-md-6 mb-4">
                <a href="Save_Nature.jsp" style="text-decoration:none;">
                    <div class="card card-nature text-center p-4 h-100">
                        <i class="fa-solid fa-tree fa-3x"></i>
                        <h4>Preserve Nature 💚</h4>
                        <p>🌿 Protect Trees, Preserve Nature, Sustain Life 🌎</p>
                    </div>
                </a>
            </div>

            <!-- Help Center -->
            <div class="col-md-6 mb-4">
                <a href="help_center.jsp" style="text-decoration:none;">
                    <div class="card card-help text-center p-4 h-100">
                        <i class="fa fa-user-circle fa-3x"></i>
                        <h4>Help Center</h4>
                        <p>24×7 Support Service</p>
                    </div>
                </a>
            </div>

        </div>
    </div>
</div>


<%@include file="all_component/footer.jsp" %>
</body>
</html>
