<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Tree Cutting Permission FAQ</title>
   <%@include file="allCss.jsp"%>
       <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <!-- Bootstrap 4 CSS -->
  <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">

  <style>
    .card-header {
      background-color: #2e7d32; /* Professional tree green */
    }

    .card-header .btn-link {
      color: #ffffff;
      font-weight: bold;
      text-decoration: none;
    }

    .card-header .btn-link:hover {
      text-decoration: underline;
    }

    body {
      background-color: #f0fff4;
    }
                    .navbar {
      background-color: #2e7d32;
    }
    

    h2 {
      font-weight: bold;
    }
  </style>
</head>
<body>
<%@include file="navbar.jsp" %>
  <div class="container my-5">
    <h2 class="text-center text-success mb-4"><i class="fa-solid fa-circle-question"></i> Frequently Asked Questions</h2>

    <div class="accordion" id="faqAccordion">

      <!-- FAQ 1 -->
      <div class="card">
        <div class="card-header" id="faq1Heading">
          <h5 class="mb-0">
            <button class="btn btn-link" data-toggle="collapse" data-target="#faq1">
              1. Who can apply for tree cutting permission?
            </button>
          </h5>
        </div>
        <div id="faq1" class="collapse show" data-parent="#faqAccordion">
          <div class="card-body">
            Any landowner, institution, or registered company can apply with valid documents.
          </div>
        </div>
      </div>

      <!-- FAQ 2 -->
      <div class="card">
        <div class="card-header" id="faq2Heading">
          <h5 class="mb-0">
            <button class="btn btn-link collapsed" data-toggle="collapse" data-target="#faq2">
              2. What documents are required?
            </button>
          </h5>
        </div>
        <div id="faq2" class="collapse" data-parent="#faqAccordion">
          <div class="card-body">
            ID proof, land ownership proof, tree photos, site map, and a No Objection Certificate (NOC).
          </div>
        </div>
      </div>

      <!-- FAQ 3 -->
      <div class="card">
        <div class="card-header" id="faq3Heading">
          <h5 class="mb-0">
            <button class="btn btn-link collapsed" data-toggle="collapse" data-target="#faq3">
              3. How long does the approval process take?
            </button>
          </h5>
        </div>
        <div id="faq3" class="collapse" data-parent="#faqAccordion">
          <div class="card-body">
            It usually takes 7â15 working days, depending on document verification and inspection.
          </div>
        </div>
      </div>

      <!-- FAQ 4 -->
      <div class="card">
        <div class="card-header" id="faq4Heading">
          <h5 class="mb-0">
            <button class="btn btn-link collapsed" data-toggle="collapse" data-target="#faq4">
              4. Can I apply offline?
            </button>
          </h5>
        </div>
        <div id="faq4" class="collapse" data-parent="#faqAccordion">
          <div class="card-body">
            No. All applications must be submitted online through the official portal.
          </div>
        </div>
      </div>

      <!-- FAQ 5 -->
      <div class="card">
        <div class="card-header" id="faq5Heading">
          <h5 class="mb-0">
            <button class="btn btn-link collapsed" data-toggle="collapse" data-target="#faq5">
              5. What happens if I cut trees without permission?
            </button>
          </h5>
        </div>
        <div id="faq5" class="collapse" data-parent="#faqAccordion">
          <div class="card-body">
            Unauthorized cutting is punishable under environmental protection laws with fines or legal action.
          </div>
        </div>
      </div>

      <!-- FAQ 6 -->
      <div class="card">
        <div class="card-header" id="faq6Heading">
          <h5 class="mb-0">
            <button class="btn btn-link collapsed" data-toggle="collapse" data-target="#faq6">
              6. How can I track my application status?
            </button>
          </h5>
        </div>
        <div id="faq6" class="collapse" data-parent="#faqAccordion">
          <div class="card-body">
            Login to your account and go to "My Applications" to view current status and updates.
          </div>
        </div>
      </div>

      <!-- FAQ 7 -->
      <div class="card">
        <div class="card-header" id="faq7Heading">
          <h5 class="mb-0">
            <button class="btn btn-link collapsed" data-toggle="collapse" data-target="#faq7">
              7. Is there a fee to apply?
            </button>
          </h5>
        </div>
        <div id="faq7" class="collapse" data-parent="#faqAccordion">
          <div class="card-body">
            Yes, a nominal fee is required which varies by location and type of tree.
          </div>
        </div>
      </div>

      <!-- FAQ 8 -->
      <div class="card">
        <div class="card-header" id="faq8Heading">
          <h5 class="mb-0">
            <button class="btn btn-link collapsed" data-toggle="collapse" data-target="#faq8">
              8. Can I cancel my application?
            </button>
          </h5>
        </div>
        <div id="faq8" class="collapse" data-parent="#faqAccordion">
          <div class="card-body">
            Yes, you can cancel your application before inspection. Fees may not be refunded.
          </div>
        </div>
      </div>

      <!-- FAQ 9 -->
      <div class="card">
        <div class="card-header" id="faq9Heading">
          <h5 class="mb-0">
            <button class="btn btn-link collapsed" data-toggle="collapse" data-target="#faq9">
              9. What if my application is rejected?
            </button>
          </h5>
        </div>
        <div id="faq9" class="collapse" data-parent="#faqAccordion">
          <div class="card-body">
            You'll receive an explanation. You can appeal or submit a revised application.
          </div>
        </div>
      </div>

      <!-- FAQ 10 -->
      <div class="card">
        <div class="card-header" id="faq10Heading">
          <h5 class="mb-0">
            <button class="btn btn-link collapsed" data-toggle="collapse" data-target="#faq10">
              10. Can I apply for multiple trees at once?
            </button>
          </h5>
        </div>
        <div id="faq10" class="collapse" data-parent="#faqAccordion">
          <div class="card-body">
            Yes, you can apply for multiple trees in one application by listing each with details.
          </div>
        </div>
        

        
      </div>
      
                    <div class="text-center mt-4 ">
      <button class="btn btn-secondary mr-2" onclick="window.history.back();">Back</button>
      <a href="index.jsp"><button class="btn btn-danger" onclick="window.close();">Close</button></a>
    </div>
  </div>

    </div>
  </div>
  


  <!-- Bootstrap 4 JS -->
  <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.5.2/dist/js/bootstrap.bundle.min.js"></script>
<%@include file="../all_component/footer.jsp" %>
</body>
</html>
