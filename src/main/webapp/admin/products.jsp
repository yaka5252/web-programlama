<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%
    if (session.getAttribute("loggedUser") == null || !"ADMIN".equals(((com.eticaret.model.User)session.getAttribute("loggedUser")).getRole())) {
        response.sendRedirect("../login"); return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ürün Yönetimi - E-Ticaret Admin</title>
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
    <div class="d-flex justify-content-between align-items-center mb-4">
        <h2>Ürün Listesi</h2>
        <a href="products?action=new" class="btn btn-primary">+ Yeni Ürün Ekle</a>
    </div>

    <div class="card shadow-sm">
        <div class="card-body p-0 table-responsive">
            <table class="table table-hover m-0 align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Görsel</th>
                        <th>Ürün Adı</th>
                        <th>Fiyat</th>
                        <th>Stok</th>
                        <th>Durum</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="prod" items="${productList}">
                        <tr>
                            <td>${prod.id}</td>
                            <td>
                                <img src="${not empty prod.imageUrl ? prod.imageUrl : 'https://via.placeholder.com/40'}" style="width:40px; height:40px; object-fit:cover;">
                            </td>
                            <td><strong>${prod.name}</strong></td>
                            <td><fmt:formatNumber value="${prod.price}" type="currency" currencySymbol="₺"/></td>
                            <td>
                                <span class="badge ${prod.stock > 10 ? 'bg-success' : (prod.stock > 0 ? 'bg-warning text-dark' : 'bg-danger')}">
                                    ${prod.stock}
                                </span>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${prod.active}"><span class="badge bg-primary">Aktif</span></c:when>
                                    <c:otherwise><span class="badge bg-secondary">Pasif</span></c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty productList}">
                        <tr><td colspan="6" class="text-center p-4 text-muted">Sistemde kayıtlı ürün bulunamadı.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>