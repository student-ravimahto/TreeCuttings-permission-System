<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
 <%@page isELIgnored="false" %>

<div class= "container-fluid" style="height: 10px; background-color:#2e7d32"></div>

<div class="container-fluid p-3 bg-light">
  <div class="row align-items-center">
    <div class="col-md-3 text-success">
      <h3><i class="fa-solid fa-tree"></i> TreeCut Permit</h3>
    </div>

    <div class="col-md-3 text-right">
       <c:if test="${not empty userobj}">
    <a class="btn btn-success text-white"><i 
      class="fas fa-user"></i>${userobj.name }</a >
      <a data-toggle="modal" data-target="#exampleModalCenter"  
      class="btn btn-primary text-white"><i 
      class="fa-solid fa-right-to-bracket"></i> Logout</a>
    </c:if>
    
        <c:if test="${empty userobj}">
    <a href="../login.jsp" class="btn btn-success"><i 
      class="fa-solid fa-right-to-bracket"></i> Login</a >
      <a href="../register.jsp" class="btn btn-primary text-white"><i 
      class="fas fa-user-plus"></i> Register</a>
      
      </c:if>

    </div>
  </div>
</div>

<!-- logout modal -->

<!-- Button trigger modal -->


<!-- Modal -->
<div class="modal fade" id="exampleModalCenter" tabindex="-1" role="dialog" aria-labelledby="exampleModalCenterTitle" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered" role="document">
    <div class="modal-content">
      <div class="modal-header">
        <h5 class="modal-title" id="exampleModalLongTitle"></h5>
        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
          <span aria-hidden="true">&times;</span>
        </button>
      </div>
      <div class="modal-body">
      <div class="text-center">
         <h4>Do You want logout</h4>
        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
        <a href="../logout"type="button" class="btn btn-primary text-white">Logout</a>
      </div>
      </div>
      <div class="modal-footer">
        
      </div>
    </div>
  </div>
</div>

<!-- end logout modal -->

<nav class="navbar navbar-expand-lg navbar-dark bg-#2e7d32">
  <a class="navbar-brand" href="#"><i class="fa-solid fa-house"></i></a>
  <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" 
    aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
    <span class="navbar-toggler-icon"></span>
  </button>

  <div class="collapse navbar-collapse" id="navbarSupportedContent">
    <ul class="navbar-nav mr-auto">
                  <li class="nav-item">
                <a class="nav-link" href="home.jsp">🏠 Dashboard</a>
            </li>
                  <li class="nav-item">
                <a class="nav-link" href="View Applications.jsp">📄 Applications</a>
            </li>
      
     <li class="nav-item active">
        <a class="nav-link" href="parameter.jsp"><i class="fa-solid fa-user"></i> Manage Users</a>
      </li>
      
       <li class="nav-item active"><a 
      class="nav-link" href="helpCenter.jsp">📋 User Help Requests</a></li>
      
            <li class="nav-item active"><a 
      class="nav-link" href="faq.jsp"><i class="fa-solid fa-circle-question"></i> FAQ</a></li>
      
            <li class="nav-item dropdown">
                <a class="nav-link dropdown-toggle" href="#" id="adminDropdown" role="button" 
                   data-toggle="dropdown" aria-haspopup="true" aria-expanded="false">
                   🔽 More
                </a>
                <div class="dropdown-menu" aria-labelledby="adminDropdown">
                    
                    <a class="dropdown-item" href="#">📊 Reports</a>
                    <div class="dropdown-divider"></div>
                    
 
                    <div class="dropdown-divider"></div>
                    <a class="dropdown-item text-danger" href="#">🚪 Logout</a>
                    
                </div>
            </li>
      
    </ul>
    <form class="form-inline my-2 my-lg-0">
    <a href="admin_settings.jsp" class="btn btn-light my-2 my-sm-0">
    <i class="fa-solid fa-gear"></i> Setting
</a>

     <a href="ContactUs.jsp" class="btn btn-light my-2 my-sm-0 ml-1 " type="submit"><i class="fa-solid fa-phone-volume"></i> Contact Us</a>
    </form>
  </div>
</nav>

<script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>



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
