<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Help Center - Tree Cutting Permission System</title>
    
    <%@include file="all_component/allCss.jsp" %>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <style>
        body {
            background: linear-gradient(to right, #e8f5e9, #f1f8e9);
            font-family: 'Segoe UI', sans-serif;
        }
        .help-wrapper {
            max-width: 1100px;
            margin: 50px auto;
            padding: 20px;
        }
        .help-header {
            text-align: center;
            margin-bottom: 40px;
        }
        .help-header h2 {
            font-size: 2.5rem;
            color: #2e7d32;
            font-weight: bold;
        }
        .help-header p {
            color: #555;
            font-size: 1.1rem;
        }
        /* FAQ Cards */
        .faq-section {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(320px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }
        .faq-card {
            background: #fff;
            border-radius: 16px;
            padding: 20px;
            box-shadow: 0 6px 15px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
            cursor: pointer;
            position: relative;
        }
        .faq-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }
        .faq-card h5 {
            color: #1b5e20;
            font-size: 1.1rem;
            margin-bottom: 10px;
        }
        .faq-card p {
            font-size: 0.95rem;
            color: #444;
            line-height: 1.5;
            display: none;
        }
        .faq-card.active p {
            display: block;
        }
        .faq-card::after {
            content: "+";
            position: absolute;
            top: 20px;
            right: 20px;
            font-size: 1.5rem;
            color: #2e7d32;
        }
        .faq-card.active::after {
            content: "-";
        }
        /* Contact Form */
        .contact-card {
            background: #ffffff;
            border-radius: 18px;
            padding: 30px;
            box-shadow: 0 8px 18px rgba(0,0,0,0.1);
        }
        .contact-card h4 {
            color: #2e7d32;
            margin-bottom: 15px;
        }
        .form-control {
            border-radius: 10px;
            padding: 12px;
            border: 1px solid #c8e6c9;
        }
        .btn-unique {
            background: #2e7d32;
            color: #fff;
            border-radius: 12px;
            padding: 12px;
            font-weight: bold;
            transition: background 0.3s;
        }
        .btn-unique:hover {
            background: #1b5e20;
        }
    </style>
</head>
<body>
<%@include file="all_component/navbar.jsp" %>

<div class="help-wrapper">
    <!-- Header -->
    <div class="help-header">
        <h2>🌿 Help Center</h2>
        <p>Get answers, resolve issues, and reach out to us for support</p>
    </div>

    <!-- FAQ Section -->
    <div class="faq-section">
        <div class="faq-card" onclick="toggleFAQ(this)">
            <h5>How do I apply for permission?</h5>
            <p>Go to the <b>Apply for Permission</b> page, fill in the required details, and submit. 
            You can track status from your dashboard.</p>
        </div>
        <div class="faq-card" onclick="toggleFAQ(this)">
            <h5>How long does approval take?</h5>
            <p>Approvals usually take <b>7–10 working days</b> depending on inspections and verification.</p>
        </div>
        <div class="faq-card" onclick="toggleFAQ(this)">
            <h5>Who should I contact for urgent issues?</h5>
            <p>You can contact the <b>Forest Department Office</b> through the Help Form below or call our helpline.</p>
        </div>
    </div>

    <!-- Contact Form -->
    <div class="contact-card">
        <h4>📩 Submit a Help Request</h4>
        
        <c:if test="${not empty successMsg}">
    <div class="alert alert-success">${successMsg}</div>
    <c:remove var="successMsg" scope="session"/>
</c:if>

<c:if test="${not empty errorMsg}">
    <div class="alert alert-danger">${errorMsg}</div>
    <c:remove var="errorMsg" scope="session"/>
</c:if>
        
        
        <form action="help_center" method="post">
            <div class="mb-3">
                <label class="form-label">Your Name</label>
                <input type="text" name="name" class="form-control" placeholder="Enter your full name" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Email Address</label>
                <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
            </div>
            <div class="mb-3">
                <label class="form-label">Query / Issue</label>
                <textarea name="message" class="form-control" rows="4" placeholder="Describe your issue..." required></textarea>
            </div>
            <button type="submit" class="btn btn-unique w-100">Submit Request</button>
        </form>
    </div>
</div>

<script>
    function toggleFAQ(card) {
        card.classList.toggle("active");
    }
</script>

<%@include file="all_component/footer.jsp" %>
</body>
</html>
