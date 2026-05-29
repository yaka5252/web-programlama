<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>${product.name} - E-Ticaret Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
    <div class="container">
        <a class="navbar-brand" href="home">E-Ticaret Portalı</a>
        <a href="cart" class="btn btn-warning ms-auto">Sepetim</a>
    </div>
</nav>

<div class="container mt-5 mb-5">
    <div class="row bg-white p-4 rounded shadow-sm">
        
        <div class="col-md-6 text-center">
            <img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/600x400?text=Gorsel+Yok'}" 
                 class="img-fluid rounded" alt="${product.name}" style="max-height: 400px; object-fit: contain;">
        </div>
        
        <div class="col-md-6 d-flex flex-column justify-content-center mt-4 mt-md-0">
            <h2 class="mb-2">${product.name}</h2>
            <p class="text-muted mb-4">Kategori ID: ${product.categoryId}</p>
            
            <h3 class="text-success mb-3 border-bottom pb-3">
                <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₺" minFractionDigits="2"/>
            </h3>
            
            <p class="lead mb-4">${product.description}</p>
            
            <c:choose>
                <c:when test="${product.stock > 0}">
                    <div class="alert alert-success mb-4">
                        <strong>Stok Durumu:</strong> Mevcut (${product.stock} adet)
                    </div>
                    
                    <form action="cart" method="POST" class="d-flex align-items-center">
                        <input type="hidden" name="action" value="add">
                        <input type="hidden" name="productId" value="${product.id}">
                        
                        <label class="me-2 fw-bold">Adet:</label>
                        <input type="number" name="quantity" class="form-control w-25 me-3" value="1" min="1" max="${product.stock}" required>
                        
                        <button type="submit" class="btn btn-success btn-lg">Sepete Ekle</button>
                    </form>
                </c:when>
                <c:otherwise>
                    <div class="alert alert-danger mb-4">
                        <strong>Stok Durumu:</strong> Tükendi
                    </div>
                    <button class="btn btn-secondary btn-lg" disabled>Sepete Ekle</button>
                </c:otherwise>
            </c:choose>

        </div>
    </div>
</div>

</body>
</html>