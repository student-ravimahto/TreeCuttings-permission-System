<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
	 <%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
 <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Tree Cutting Permission System</title>
    <%@include file="all_component/allCss.jsp" %>


    <!-- Bootstrap 4 -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <!-- Font Awesome (Optional) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">

    <style>
        body {
            margin: 0;
            padding: 0;
            background: url("img/tree1.jpg") no-repeat center center fixed;
            background-size: cover;
        }

        .overlay {
            background-color: rgba(0, 100, 0, 0.6);
            min-height: 100vh;
        }

        .hero-section {
            height: 90vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            text-shadow: 2px 2px 4px #000;
            text-align: center;
        }

        .hero-text h1 {
            font-size: 3rem;
            font-weight: bold;
        }

        .btn-custom {
            padding: 10px 25px;
            font-size: 18px;
            background-color: #2e7d32;
            border-color: #2e7d32;
            color: white;
        }

        .btn-custom:hover {
            background-color: #1b5e20;
            color: #fff;
        }

        .section-box {
            background: #f0fff4;
            padding: 30px;
            border-left: 6px solid #2e7d32;
            margin-bottom: 30px;
            border-radius: 10px;
            box-shadow: 0px 2px 10px rgba(0,0,0,0.1);
        }

        footer {
            background-color: #1b5e20;
            color: white;
        }

        .nav-link {
            color: white !important;
        }

        .navbar {
            background-color: #2e7d32;
        }
    </style>
</head>
<body>


<!-- Navbar -->
<%@include file="all_component/navbar.jsp" %>

<!-- Hero Section -->


<!-- Main Content -->
<!-- Main Content -->
<div class="container my-5">

    <!-- Apply Now -->
    
    <div class="section-box row justify-content-center">
    
        <h3><i class="fas fa-edit text-success"></i> 1. Apply Now</h3>
        <p>
            Citizens and Companies can submit applications online. Make sure to review the guidelines and prepare the required documents before applying.
        </p>
        <a href="appliction.jsp" class="btn btn-success">Start Application</a>

    </div>

    <!-- Instructions and Documents side by side -->
    <div class="row justify-content-center">
        <!-- Instructions -->
        <div class="col-md-6">
            <div class="section-box">
                <h3><i class="fas fa-info-circle text-success"></i> 2. Instructions for Tree Cutting</h3>
                <ul>
                    <li>Applications must be submitted online only.</li>
                    <li>Clearly mention the number and type of trees to be cut.</li>
                    <li>Provide a valid reason (construction, safety, etc.).</li>
                    <li>Upload site photos and tree images.</li>
                    <li>All uploads must be in PDF or JPG format.</li>
                </ul>
                
            </div>
        </div>

        <!-- Mandatory Documents -->
        <div class="col-md-6">
            <div class="section-box">
                <h3><i class="fas fa-file-alt text-success"></i> 3. Mandatory Documents</h3>
                <ol>
                    <li>Applicant ID Proof (Aadhaar, Company Reg.)</li>
                    <li>Ownership proof of land</li>
                    <li>Photograph of tree(s)</li>
                    <li>Site map showing location</li>
                    <li>No-Objection Certificate (NOC)</li>
                </ol>
            </div>
        </div>
    </div>

</div>


<!-- Footer -->
<footer class="text-center py-3">
    &copy; 2025 Tree Cutting Permission System | Govt. of India
</footer>

<!-- Scripts -->
<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
