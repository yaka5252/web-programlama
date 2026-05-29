<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    // Güvenlik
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
    <title>Kategori Yönetimi - E-Ticaret Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="dashboard.jsp">E-Ticaret Admin</a>
        <div class="navbar-nav me-auto">
            <a class="nav-link" href="products">Ürünler</a>
            <a class="nav-link active" href="categories">Kategoriler</a>
        </div>
        <div class="d-flex">
            <span class="navbar-text me-3 text-white">Admin: ${loggedUser.fullName}</span>
            <a href="../login.jsp" class="btn btn-outline-light btn-sm">Çıkış</a>
        </div>
    </div>
</nav>

<div class="container mt-4 mb-5">
    <div class="row">
        <div class="col-md-4">
            <div class="card shadow-sm">
                <div class="card-header bg-primary text-white">Yeni Kategori Ekle</div>
                <div class="card-body">
                    <form action="categories" method="POST">
                        <div class="mb-3">
                            <label class="form-label">Kategori Adı</label>
                            <input type="text" name="name" class="form-control" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Açıklama</label>
                            <textarea name="description" class="form-control" rows="3"></textarea>
                        </div>
                        <div class="mb-3 form-check">
                            <input type="checkbox" class="form-check-input" name="isActive" id="isActive" checked>
                            <label class="form-check-label" for="isActive">Aktif mi?</label>
                        </div>
                        <button type="submit" class="btn btn-success w-100">Kaydet</button>
                    </form>
                </div>
            </div>
        </div>

        <div class="col-md-8">
            <div class="card shadow-sm">
                <div class="card-header bg-dark text-white">Mevcut Kategoriler</div>
                <div class="card-body p-0">
                    <table class="table table-striped table-hover m-0">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Kategori Adı</th>
                                <th>Açıklama</th>
                                <th>Durum</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="cat" items="${categoryList}">
                                <tr>
                                    <td>${cat.id}</td>
                                    <td><strong>${cat.name}</strong></td>
                                    <td>${cat.description}</td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${cat.active}">
                                                <span class="badge bg-success">Aktif</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge bg-danger">Pasif</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty categoryList}">
                                <tr>
                                    <td colspan="4" class="text-center text-muted">Kayıtlı kategori bulunamadı.</td>
                                </tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

</body>
</html>