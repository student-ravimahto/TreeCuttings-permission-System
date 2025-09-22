<%@page import="com.DB.DBConnect"%>
<%@page import="com.DAO.inspectionDAOImpl"%>
<%@page import="com.entity.Inspection"%>
<%@page import="java.util.List"%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<html>
<head>
    <title>Inspection Scheduling</title>
    <link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css">
    <style>
        body { background-color: #e0f5e9; }
        .container {
            background-color: #d4edda;
            padding: 30px;
            border-radius: 10px;
            margin-top: 40px;
        }
        h2 { color: #155724; }
        .table th, .table td { vertical-align: middle; }
    </style>
</head>
<body>
<div class="container">
    <h2 class="text-center mb-4">🌲 Schedule Inspections</h2>

    <form method="post" class="mb-4">
        <div class="form-row">
            <div class="col-md-3">
                <input type="number" name="applicationId" class="form-control" placeholder="Application ID" required>
            </div>
            <div class="col-md-4">
                <input type="text" name="officerName" class="form-control" placeholder="Officer Name" required>
            </div>
            <div class="col-md-3">
                <input type="date" name="scheduleDate" class="form-control" required>
            </div>
            <div class="col-md-2">
                <button class="btn btn-success btn-block">Assign</button>
            </div>
        </div>
    </form>

    <h4 class="mb-3">📋 Scheduled Inspections</h4>
    <table class="table table-bordered">
        <thead class="thead-dark">
        <tr>
            <th>ID</th>
            <th>Application ID</th>
            <th>Officer</th>
            <th>Date</th>
        </tr>
        </thead>
        <tbody>
        <%
        inspectionDAOImpl dao = new inspectionDAOImpl(DBConnect.getConn());
        List<Inspection> list = dao.addInspection();
        for (Inspection insp : list) {
        %>
        <tr>
            <td><%= insp.getId() %></td>
            <td><%= insp.getApplicationId() %></td>
            <td><%= insp.getOfficerName() %></td>
            <td><%= insp.getInspectionDate() %></td>
        </tr>
        <%
                }
            
        %>
        
      
        </tbody>
    </table>
</div>
</body>
</html>
