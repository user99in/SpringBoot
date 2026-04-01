<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Products - ShopEasy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand fw-bold" href="/">🛒 ShopEasy</a>
        <form class="d-flex mx-auto" action="/search" method="get">
            <input class="form-control me-2" type="search" name="keyword"
                   placeholder="Search products..." value="${keyword}">
            <button class="btn btn-outline-light" type="submit">Search</button>
        </form>
        <div class="ms-auto d-flex gap-2">
            <c:choose>
                <c:when test="${not empty sessionScope.loggedUser}">
                    <span class="text-white align-self-center">Hi, ${sessionScope.loggedUser.name}</span>
                    <a href="/logout" class="btn btn-danger btn-sm">Logout</a>
                </c:when>
                <c:otherwise>
                    <a href="/login" class="btn btn-outline-light btn-sm">Login</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>

<!-- Products Grid -->
<div class="container mt-4">
    <h2 class="mb-4">All Products</h2>

    <c:if test="${empty products}">
        <div class="alert alert-info">No products found.</div>
    </c:if>

    <div class="row row-cols-1 row-cols-md-3 g-4">
        <c:forEach var="product" items="${products}">
            <div class="col">
                <div class="card h-100 shadow-sm">
                    <img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/300x200'}"
                         class="card-img-top" style="height:200px;object-fit:cover;" alt="${product.name}">
                    <div class="card-body">
                        <span class="badge bg-secondary mb-2">${product.category}</span>
                        <h5 class="card-title">${product.name}</h5>
                        <p class="card-text text-muted small">${product.description}</p>
                        <p class="fw-bold text-primary fs-5">₹<fmt:formatNumber value="${product.price}" pattern="#,##0.00"/></p>
                    </div>
                    <div class="card-footer d-flex gap-2">
                        <a href="/product/${product.id}" class="btn btn-outline-primary btn-sm">View Details</a>
                        <a href="/cart/add?productId=${product.id}" class="btn btn-primary btn-sm">Add to Cart</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
