<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    if (session.getAttribute("loggedUser") == null || !"ADMIN".equals(((com.eticaret.model.User)session.getAttribute("loggedUser")).getRole())) {
        response.sendRedirect("../login"); return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ürün Ekle - E-Ticaret Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="dashboard.jsp">E-Ticaret Admin</a>
        <div class="navbar-nav me-auto">
            <a class="nav-link active" href="products">Ürünler</a>
            <a class="nav-link" href="categories">Kategoriler</a>
        </div>
        <a href="../login.jsp" class="btn btn-outline-light btn-sm">Çıkış</a>
    </div>
</nav>

<div class="container mb-5">
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white d-flex justify-content-between align-items-center">
                    <h5 class="mb-0">Yeni Ürün Ekle</h5>
                    <a href="products" class="btn btn-light btn-sm">Geri Dön</a>
                </div>
                <div class="card-body">
                    <c:if test="${not empty errorMessage}">
                        <div class="alert alert-danger">${errorMessage}</div>
                    </c:if>

                    <form action="products" method="POST">
                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label class="form-label">Kategori Seçin <span class="text-danger">*</span></label>
                                <select name="categoryId" class="form-select" required>
                                    <option value="">Seçiniz...</option>
                                    <c:forEach var="cat" items="${categoryList}">
                                        <c:if test="${cat.active}">
                                            <option value="${cat.id}">${cat.name}</option>
                                        </c:if>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label">Ürün Adı <span class="text-danger">*</span></label>
                                <input type="text" name="name" class="form-control" required>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Açıklama</label>
                            <textarea name="description" class="form-control" rows="3"></textarea>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-4">
                                <label class="form-label">Fiyat (₺) <span class="text-danger">*</span></label>
                                <input type="number" step="0.01" name="price" class="form-control" min="0.01" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Stok Miktarı <span class="text-danger">*</span></label>
                                <input type="number" name="stock" class="form-control" min="0" required>
                            </div>
                            <div class="col-md-4">
                                <label class="form-label">Görsel URL</label>
                                <input type="text" name="imageUrl" class="form-control" placeholder="https://...">
                            </div>
                        </div>

                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" name="isActive" id="isActive" checked>
                            <label class="form-check-label" for="isActive">Kullanıcılara Gösterilsin mi?</label>
                        </div>

                        <hr>
                        <button type="submit" class="btn btn-success btn-lg w-100">Ürünü Sisteme Kaydet</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>