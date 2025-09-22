<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Save Nature</title>
    <%@include file="all_component/allCss.jsp"%>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">




  <style>
    body {
      background: #e8f5e9; /* light green */
      font-family: Arial, sans-serif;
    }
    .card {
      border-radius: 12px;
      box-shadow: 0 4px 12px rgba(0,0,0,0.1);
      margin-bottom: 20px;
    }
    h1 {
      color: #2e7d32;
      font-weight: bold;
    }
    h4 {
      color: #1b5e20;
    }
  </style>
</head>
<body>

<%@ include file="all_component/navbar.jsp" %>

<div class="container mt-5">
  <div class="text-center">
    <h1>🌱 Save Nature 🌍</h1>
    <p class="lead">Protecting our environment for future generations</p>
  </div>

  <!-- Why Save Nature -->
  <div class="card p-4">
    <h4>Why We Should Save Nature</h4>
    <ul>
      <li>🌍 For Human Survival – clean air, water, soil.</li>
      <li>🦋 For Biodiversity – protect plants & animals.</li>
      <li>🌡 For Climate Stability – forests absorb carbon.</li>
      <li>👶 For Future Generations – ensure sustainability.</li>
      <li>💚 For Health – clean environment improves life.</li>
    </ul>
  </div>

  <!-- Ways to Save Nature -->
  <div class="card p-4">
    <h4>Ways to Save Nature</h4>
    <ul>
      <li>🌳 Plant more trees</li>
      <li>♻ Reduce, Reuse, Recycle</li>
      <li>💧 Save water and avoid wastage</li>
      <li>⚡ Use renewable energy</li>
      <li>🚯 Avoid plastic, use eco-friendly products</li>
      <li>🦉 Protect wildlife and forests</li>
      <li>🚴 Live sustainably – walk, cycle, or use public transport</li>
    </ul>
  </div>

  <!-- Global Initiatives -->
  <div class="card p-4">
    <h4>Global Initiatives</h4>
    <ul>
      <li>🌍 UN Sustainable Development Goals</li>
      <li>🤝 Paris Agreement on Climate Change</li>
      <li>🐼 World Wildlife Fund (WWF) programs</li>
      <li>🌏 Earth Day (April 22) awareness campaigns</li>
    </ul>
  </div>

  <!-- Quote -->
  <div class="card p-4 text-center bg-light">
    <blockquote>
      "The Earth provides enough to satisfy every man’s needs, but not every man’s greed."  
      <footer>- Mahatma Gandhi</footer>
    </blockquote>
  </div>
</div>

<%@include file="all_component/footer.jsp" %>

</body>
</html>