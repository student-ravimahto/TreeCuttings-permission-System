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
    <title>Informed User - Tree Cutting System</title>
    <%@include file="all_component/allCss.jsp"%>
        <c:if test="${empty userobj }">
        <c:redirect url="login.jsp"/>
    </c:if>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.6.0/css/all.min.css" rel="stylesheet">

    <style>
        body {
            background: linear-gradient(135deg, #e8f5e9, #ffffff);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        h2 {
            font-weight: bold;
            color: #2e7d32;
            margin-bottom: 40px;
            text-align: center;
        }

        .settings-card {
            background-color: #ffffff;
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 25px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }

        table {
            border-collapse: separate;
            border-spacing: 0 10px;
        }

        thead th {
            background-color: #2e7d32;
            color: #fff;
            border: none;
            text-align: center;
        }

        tbody td {
            background: #f1f8e9;
            vertical-align: middle;
            text-align: center;
            border: none;
        }

        tbody tr:hover td {
            background: #dcedc8;
            transition: 0.3s;
        }

        .form-inline input[type="text"] {
            border-radius: 20px;
            border: 2px solid #2e7d32;
            padding: 5px 10px;
            width: 80%;
        }

        .btn-update {
            background-color: #388e3c;
            color: white;
            border-radius: 20px;
            font-weight: 600;
            padding: 5px 15px;
            margin-left: 5px;
            transition: 0.3s;
        }

        .btn-update:hover {
            background-color: #2e7d32;
            transform: scale(1.05);
        }

        .alert {
            border-radius: 15px;
            font-weight: 500;
        }

        @media (max-width: 768px) {
            .form-inline input[type="text"] {
                width: 100%;
                margin-bottom: 5px;
            }

            .btn-update {
                width: 100%;
                margin-left: 0;
            }
        }
    </style>
</head>
<body>

<%@include file="all_component/navbar.jsp"%>

<div class="container mt-5">
    <h2><i class="fas fa-cogs"></i> Informed User</h2>

    <%
        String msg = (String) request.getAttribute("msg");
        if (msg != null) {
    %>
        <div class="alert alert-info text-center"><%= msg %></div>
    <%
        }
        SettingsDAOImpl dao = new SettingsDAOImpl(DBConnect.getConn());
        List<Settings> list = dao.getAll();
    %>

    <div class="settings-card">
        <table class="table">
            <thead>
            <tr>
                <th>ID</th>
                <th>Parameter</th>
                <th>Value</th>
                <th></th>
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
                    <form action="AdminSettingsServlet" method="post" class="form-inline justify-content-center">
                        <input type="hidden" name="id" value="<%= s.getId() %>">
                        <input type="text" name="value" value="<%= s.getParameterValue() %>">
                        
                    </form>
                </td>
                <td></td>
            </tr>
            <%
                }
            %>
            </tbody>
        </table>
    </div>
</div>

<%@include file="all_component/footer.jsp" %>
</body>
</html>
