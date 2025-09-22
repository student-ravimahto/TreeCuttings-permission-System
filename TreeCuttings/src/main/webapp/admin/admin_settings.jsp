<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<%@page import="com.DAO.SettingsDAOImpl"%>
<%@page import="com.DAO.SettingsDAOI"%>
<%@page import="com.entity.Settings"%>
<%@page import="java.util.List"%>
<%@page import="com.DB.DBConnect"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Settings - Tree Cutting System</title>
     <%@include file="allCss.jsp"%>
         <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    
        <style>
        body {
            background-color: #e8f5e9;  /* ð¿ Light mint green background */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        h2 {
            color: #2c3e50;
            font-weight: bold;
        }
        
                 .navbar {
      background-color: #2e7d32;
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
    </style>
    
</head>
<body >
<%@include file="navbar.jsp" %>
<div class="container mt-4">
    <h2 class="text-center text-primary"> Admin Settings</h2>

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <div class="alert alert-info"><%= msg %></div>
    <%
        }
        SettingsDAOImpl dao = new SettingsDAOImpl(DBConnect.getConn());
        List<Settings> list = dao.getAll();
    %>

    <table class="table table-bordered table-hover mt-3">
        <thead class="thead-dark">
        <tr>
            <th>ID</th>
            <th>Parameter</th>
            <th>Value</th>
            <th>Update</th>
        </tr>
        </thead>
        <tbody>
        <%
            for (Settings s : list) {
        %>
        <tr>
            <td><%= s.getId() %></td>
            <td><%= s.getParameterName() %></td>
            <td>
                <form action="AdminSettingsServlet" method="post" class="form-inline">
                    <input type="hidden" name="id" value="<%= s.getId() %>">
                    <input type="text" name="value" value="<%= s.getParameterValue() %>" class="form-control mr-2">
                   
                </form>
            </td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
<%@include file="../all_component/footer.jsp" %>
</body>
</html>
