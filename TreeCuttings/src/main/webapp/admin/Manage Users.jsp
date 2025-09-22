<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page isELIgnored="false" %>
<%@ page import="java.util.*, com.entity.Users" %>
<!DOCTYPE html>
<html>
<head>
    <title>Manage Users</title>
    <%@ include file="allCss.jsp" %>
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
<body>

<%@ include file="navbar.jsp" %>

<div class="container mt-5">
    <h2 class="text-center mb-4">👥 Manage Registered Users</h2>

    <table class="table table-bordered table-striped table-hover">
        <thead class="thead-dark">
        <tr>
            <th>ID</th><th>Name</th><th>Email</th><th>Phone</th><th>Role</th><th>Status</th><th>Actions</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<Users> users = (List<Users>) request.getAttribute("users");
            if (users != null && !users.isEmpty()) {
                for (Users u : users) {
        %>
        <tr>
            <td><%= u.getId() %></td>
            <td><%= u.getName() %></td>
            <td><%= u.getEmail() %></td>
            <td><%= u.getPhone() %></td>
            <td><%= u.getRole() %></td>
            <td><%= u.getStatus() %></td>
            <td>
                <form action="<%= request.getContextPath() %>../user-action" method="post" style="display:inline;">
                    <input type="hidden" name="id" value="<%= u.getId() %>">
                    <% if ("Active".equals(u.getStatus())) { %>
                        <button class="btn btn-warning btn-sm" type="submit" name="action" value="block">Block</button>
                    <% } else { %>
                        <button class="btn btn-success btn-sm" type="submit" name="action" value="unblock">Unblock</button>
                    <% } %>
                    <button class="btn btn-danger btn-sm" type="submit" name="action" value="delete"
                            onclick="return confirm('Delete this user?');">Delete</button>
                </form>
            </td>
        </tr>
        <% } } else { %>
        <tr><td colspan="7" class="text-center text-danger">No users found</td></tr>
        <% } %>
        </tbody>
    </table>
</div>

<%@ include file="../all_component/footer.jsp" %>

</body>
</html>
