<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    // Güvenlik: Kullanıcı giriş yapmamışsa veya ADMIN değilse login sayfasına geri at
    com.eticaret.model.User currentUser = (com.eticaret.model.User) session.getAttribute("loggedUser");
    if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
        response.sendRedirect("../login");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Yönetici Paneli - E-Ticaret</title>
    <!-- Bootstrap CDN -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<!-- Üst Navigasyon Çubuğu -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
    <div class="container">
        <a class="navbar-brand fw-bold" href="dashboard">E-Ticaret Admin</a>
        
        <!-- Sayfalar Arası Geçiş Menüsü -->
        <div class="navbar-nav me-auto ms-3">
            <a class="nav-link" href="products">Ürünler</a>
            <a class="nav-link" href="categories">Kategoriler</a>
            <a class="nav-link" href="orders">Siparişler</a>
            <a class="nav-link" href="users">Kullanıcılar</a>
        </div>

        <div class="d-flex align-items-center">
            <span class="navbar-text me-3 text-white">
                Merhaba, <strong>${loggedUser.fullName}</strong>
            </span>
            <a href="../logout" class="btn btn-outline-danger btn-sm">Çıkış Yap</a>
        </div>
    </div>
</nav>

<div class="container mt-5 mb-5">
    
    <!-- Karşılama / Tebrik Mesajı -->
    <div class="row">
        <div class="col-md-12">
            <div class="alert alert-success shadow-sm border-0 border-start border-5 border-success">
                <h5 class="alert-heading fw-bold">Sistem Özeti</h5>
                <p class="mb-0">MVC Mimarisi, PostgreSQL Veritabanı bağlantısı, DAO katmanı ve Session (Oturum) yönetimi başarıyla entegre edildi. Aşağıdan anlık istatistikleri görebilirsiniz.</p>
            </div>
        </div>
    </div>
    
    <!-- İstatistik Kartları (Senin İstediğin Temiz Tasarım) -->
    <div class="row mt-4">
        <div class="col-md-3">
            <div class="card text-white bg-primary mb-3 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title">Ürünler</h5>
                    <a href="products" class="btn btn-light btn-sm w-100 fw-bold text-primary">Yönet</a>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-white bg-success mb-3 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title">Kategoriler</h5>
                    <a href="categories" class="btn btn-light btn-sm w-100 fw-bold text-success">Yönet</a>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-dark bg-warning mb-3 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title">Siparişler</h5>
                    <a href="orders" class="btn btn-light btn-sm w-100 fw-bold text-warning">Yönet</a>
                </div>
            </div>
        </div>
        <div class="col-md-3">
            <div class="card text-white bg-info mb-3 shadow-sm border-0">
                <div class="card-body">
                    <h5 class="card-title">Kullanıcılar</h5>
                    <a href="users" class="btn btn-light btn-sm w-100 fw-bold text-info">Yönet</a>
                </div>
            </div>
        </div>
    </div>

</div>

</body>
</html>