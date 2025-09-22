<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page isELIgnored="false" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!-- Top bar -->
<div class="container-fluid" style="height: 10px; background-color:#2e7d32"></div>

<!-- Header -->
<div class="container-fluid p-3 bg-light">
  <div class="row align-items-center">
    <div class="col-md-3 text-success">
      <h3><i class="fa-solid fa-tree"></i> TreeCut Permit</h3>
    </div>

    <c:if test="${not empty userobj}">
      <div class="col-md-3">
        
        <a href="login.jsp" class="btn btn-success">
          <i class="fa-solid fa-user-plus"></i> ${userobj.name}
        </a>
        <a href="logout" class="btn btn-primary text-white">
          <i class="fa-solid fa-right-from-bracket"></i> Logout
        </a>
      </div>
    </c:if>

    <c:if test="${empty userobj}">
      <div class="col-md-3">
        <a href="login.jsp" class="btn btn-success"> Login
        </a>
        <a href="register.jsp" class="btn btn-primary text-white">Register</a>
      </div>
    </c:if>
  </div>
</div>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
  <a class="navbar-brand" href="#"><i class="fa-solid fa-house"></i></a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" 
    aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarSupportedContent">
    <ul class="navbar-nav mr-auto">
    
      <li class="nav-item active"><a class="nav-link" href="setting.jsp">🏠 Home</a></li>
      <li class="nav-item active"><a class="nav-link" href="appliction.jsp">📄 Apply for Permission</a></li>
      <li class="nav-item active"><a class="nav-link" href="View Applications.jsp">📄 Applicatios</a></li>
      <li class="nav-item active"><a class="nav-link" href="Notices&Updates.jsp">📢 Notices & Updates</a></li>
      <li class="nav-item active"><a class="nav-link" href="track.jsp">⏳ Track Status</a></li>
      <li class="nav-item active"><a class="nav-link" href="faq.jsp"><i class="fa-solid fa-circle-question"></i> FAQ</a></li>
    </ul>
    <form class="form-inline my-2 my-lg-0">
      <a href="admin_settings.jsp" class="btn btn-light my-2 my-sm-0"><i class="fa-solid fa-circle-info"></i> Information</a>
      <a href="ContactUs.jsp" class="btn btn-light my-2 my-sm-0 ml-1"><i class="fa-solid fa-phone-volume"></i> Contact Us</a>
    </form>
  </div>
</nav>

<!-- Custom CSS -->
<style>
  /* Navbar hover effect */
  .navbar-nav .nav-link {
    color: #fff !important;
    transition: background-color 0.3s ease, color 0.3s ease;
    padding: 8px 15px;
    border-radius: 5px;
  }

  .navbar-nav .nav-link:hover {
    background-color: #1b5e20; /* Dark green */
    color: #ffeb3b !important; /* Yellow text on hover */
  }
</style>
