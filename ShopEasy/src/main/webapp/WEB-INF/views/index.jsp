<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>ShopEasy - Home</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">🛒 ShopEasy</a>
        <div class="ms-auto d-flex gap-2">
            <a href="/products" class="btn btn-outline-light btn-sm">Products</a>
            <c:choose>
                <c:when test="${not empty sessionScope.loggedUser}">
                    <span class="text-white align-self-center">Hi, ${sessionScope.loggedUser.name}</span>
                    <a href="/logout" class="btn btn-danger btn-sm">Logout</a>
                </c:when>
                <c:otherwise>
                    <a href="/login" class="btn btn-outline-light btn-sm">Login</a>
                    <a href="/register" class="btn btn-primary btn-sm">Register</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<div class="bg-primary text-white text-center py-5">
    <div class="container">
        <h1 class="display-4 fw-bold">Welcome to ShopEasy 🛒</h1>
        <p class="lead">Best products at the best prices</p>
        <a href="/products" class="btn btn-light btn-lg mt-3">Shop Now</a>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
