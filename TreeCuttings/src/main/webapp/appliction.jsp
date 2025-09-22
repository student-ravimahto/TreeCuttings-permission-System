<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Apply for Tree Cutting Permission</title>
    <%@include file="all_component/allCss.jsp" %>
    <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>

    <!-- Bootstrap 4 -->
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

    <style>
        body {
            background-color: #e8f5e9; /* light green background */
        }
        .card {
            box-shadow: 0 0 10px rgba(0, 100, 0, 0.3);
            border: none;
        }
        .btn-green {
            background-color: #388e3c;
            color: white;
        }
        .btn-green:hover {
            background-color: #2e7d32;
        }
    </style>
</head>
<body>

<%@include file="all_component/navbar.jsp" %>

<div class="container mt-4">
    <div class=" row justify-content-center">
        
        <!-- LEFT: Tree Cutting Permission Form -->
        <div class="col-md-8">
            <div class="card p-4 mb-4">
                <h3 class="text-center text-success mb-4">Tree Cutting Permission Application</h3>
                
                <c:if test="${not empty succMsg }">
                    <p class="text-center text-success">${succMsg }</p> 
                    <c:remove var="succMsg" scope="session"/>
                </c:if>

                <c:if test="${not empty failedMsg }">
                    <p class="text-center text-danger">${failedMsg }</p> 
                    <c:remove var="failedMsg" scope="session"/>
                </c:if>

                <form action="appliction" method="post" enctype="multipart/form-data">

                    <!-- Applicant Type -->
                    <div class="form-group">
                        <label>Applicant Type</label>
                        <select class="form-control" name="applicantType" required>
                            <option value="">-- Select --</option>
                            <option value="Citizen">Citizen</option>
                            <option value="Company">Company</option>
                        </select>
                    </div>

                    <div class="form-group">
                        <label>Applicant Name</label>
                        <input type="text" class="form-control" name="applicantName" required>
                    </div>

                    <div class="form-group">
                        <label>Email</label>
                        <input type="email" class="form-control" name="email" required>
                    </div>

                    <div class="form-group">
                        <label>Contact Number</label>
                        <input type="text" class="form-control" name="phone" required>
                    </div>

                    <div class="form-group">
                        <label>Tree Species</label>
                        <input type="text" class="form-control" name="treeSpecies" required>
                    </div>

                    <div class="form-group">
                        <label>Number of Trees</label>
                        <input type="number" class="form-control" name="treeCount" min="1" required>
                    </div>

                    <div class="form-group">
                        <label>Tree Location (Address)</label>
                        <textarea class="form-control" name="location" rows="3" required></textarea>
                    </div>

                    <div class="form-group">
                        <label>Reason for Cutting</label>
                        <textarea class="form-control" name="reason" rows="3" required></textarea>
                    </div>

                    <div class="form-group">
                        <label>Upload Required Documents (PDF, JPG, PNG)</label>
                        <input type="file" class="form-control-file" name="documents" accept=".pdf,.jpg,.jpeg,.png" required>
                    </div>

                    <div class="text-center">
                        <button type="submit" class="btn btn-green">Submit Application</button>
                    </div>
                </form>
            </div>
        </div>



    </div>
</div>
<%@include file="all_component/footer.jsp" %>


</body>
</html>
