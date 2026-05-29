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
    <title>Kullanıcı Yönetimi - E-Ticaret Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="dashboard.jsp">E-Ticaret Admin</a>
        <div class="navbar-nav me-auto">
            <a class="nav-link" href="products">Ürünler</a>
            <a class="nav-link" href="categories">Kategoriler</a>
            <a class="nav-link" href="orders">Siparişler</a>
            <a class="nav-link active" href="users">Kullanıcılar</a>
        </div>
        <a href="../logout" class="btn btn-outline-light btn-sm">Çıkış</a>
    </div>
</nav>

<div class="container mb-5">
    <h2 class="mb-4">Kayıtlı Kullanıcılar</h2>

    <div class="card shadow-sm">
        <div class="card-body p-0 table-responsive">
            <table class="table table-striped table-hover m-0 align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>ID</th>
                        <th>Ad Soyad</th>
                        <th>E-posta</th>
                        <th>Telefon</th>
                        <th>Rol</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="u" items="${userList}">
                        <tr>
                            <td>${u.id}</td>
                            <td><strong>${u.fullName}</strong></td>
                            <td>${u.email}</td>
                            <td>${not empty u.phone ? u.phone : '-'}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${u.role == 'ADMIN'}"><span class="badge bg-danger">Yönetici</span></c:when>
                                    <c:otherwise><span class="badge bg-primary">Müşteri</span></c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>