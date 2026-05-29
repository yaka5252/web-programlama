<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ana Sayfa - E-Ticaret Portalı</title>
    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<!-- Üst Menü (Navbar) -->
<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4 shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="home">E-Ticaret Portalı</a>
        <div class="d-flex align-items-center">
            <c:choose>
                <c:when test="${not empty sessionScope.loggedUser}">
                    <!-- Kullanıcı Giriş Yapmışsa -->
                    <span class="navbar-text text-white me-3">Merhaba, <strong>${loggedUser.fullName}</strong></span>
                    <a href="my-orders" class="btn btn-info text-white me-2">Siparişlerim</a>
                    <a href="cart" class="btn btn-warning me-3">Sepetim</a>
                    <a href="logout" class="btn btn-outline-light btn-sm">Çıkış Yap</a>
                </c:when>
                <c:otherwise>
                    <!-- Kullanıcı Giriş Yapmamışsa -->
                    <a href="login.jsp" class="btn btn-light me-2">Giriş Yap</a>
                    <a href="register.jsp" class="btn btn-outline-light">Kayıt Ol</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>

<div class="container mt-4 mb-5">
    <div class="row">
        <!-- Sol Menü: Kategoriler (Filtreleme) -->
        <div class="col-md-3 mb-4">
            <div class="list-group shadow-sm">
                <a href="home" class="list-group-item list-group-item-action ${empty selectedCategoryId ? 'active' : ''}">
                    Tüm Ürünler
                </a>
                <c:forEach var="cat" items="${categoryList}">
                    <c:if test="${cat.active}">
                        <a href="home?category=${cat.id}" class="list-group-item list-group-item-action ${selectedCategoryId == cat.id ? 'active' : ''}">
                            ${cat.name}
                        </a>
                    </c:if>
                </c:forEach>
            </div>
        </div>

        <!-- Sağ Taraf: Ürünler -->
        <div class="col-md-9">
            <div class="row">
                <c:forEach var="product" items="${productList}">
                    <div class="col-md-4 mb-4">
                        <div class="card h-100 shadow-sm border-0">
                            <!-- Görsel yoksa varsayılan bir görsel göster -->
                            <img src="${not empty product.imageUrl ? product.imageUrl : 'https://via.placeholder.com/300x200?text=Gorsel+Yok'}" 
                                 class="card-img-top" alt="${product.name}" style="height: 200px; object-fit: cover;">
                            
                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title">${product.name}</h5>
                                <!-- Fiyat Formatlama -->
                                <h4 class="text-success mb-3">
                                    <fmt:formatNumber value="${product.price}" type="currency" currencySymbol="₺" minFractionDigits="2"/>
                                </h4>
                                
                                <div class="mt-auto">
                                    <c:choose>
                                        <c:when test="${product.stock > 0}">
                                            <p class="text-success small mb-2">Stokta var (${product.stock} adet)</p>
                                        </c:when>
                                        <c:otherwise>
                                            <p class="text-danger small mb-2">Stokta Yok</p>
                                        </c:otherwise>
                                    </c:choose>
                                    
                                    <div class="d-grid gap-2">
                                        <a href="product-detail?id=${product.id}" class="btn btn-outline-primary btn-sm">Detay İncele</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
                
                <!-- Eğer veritabanında hiç ürün yoksa bilgi ver -->
                <c:if test="${empty productList}">
                    <div class="col-12">
                        <div class="alert alert-warning shadow-sm">Bu kategoride henüz bir ürün bulunmamaktadır.</div>
                    </div>
                </c:if>

            </div>
        </div>
    </div>
</div>

</body>
</html>