<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register User</title>
    <link rel="stylesheet" href="/css/style.css">
</head>
<body>
    <div class="container">
        <div class="card">
            <h2>${user.id != null ? 'Edit User' : 'Register User'}</h2>
            <form action="/users" method="post">
                <input type="hidden" name="id" value="${user.id}">
                <div class="form-group">
                    <label for="name">Full Name</label>
                    <input type="text" id="name" name="name" value="${user.name}" required placeholder="John Doe">
                </div>
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" value="${user.email}" required placeholder="john@example.com">
                </div>
                <button type="submit" class="btn">${user.id != null ? 'Update User' : 'Add User'}</button>
            </form>
            <div style="margin-top: 20px;">
                <a href="/view-user" class="btn" style="background-color: #6c757d; text-decoration: none; display: inline-block;">View All Users</a>
            </div>
        </div>
    </div>
</body>
</html>