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
    <title>Sipariş Yönetimi - E-Ticaret Admin</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-dark mb-4">
    <div class="container">
        <a class="navbar-brand" href="dashboard.jsp">E-Ticaret Admin</a>
        <div class="navbar-nav me-auto">
            <a class="nav-link" href="products">Ürünler</a>
            <a class="nav-link" href="categories">Kategoriler</a>
            <a class="nav-link active" href="orders">Siparişler</a>
        </div>
        <a href="../login.jsp" class="btn btn-outline-light btn-sm">Çıkış</a>
    </div>
</nav>

<div class="container mb-5">
    <h2 class="mb-4">Tüm Siparişler</h2>

    <div class="card shadow-sm">
        <div class="card-body p-0 table-responsive">
            <table class="table table-striped table-hover m-0 align-middle">
                <thead class="table-dark">
                    <tr>
                        <th>Sipariş No</th>
                        <th>Müşteri Adı</th>
                        <th>Tarih</th>
                        <th>Toplam Tutar</th>
                        <th>Mevcut Durum</th>
                        <th>Durum Güncelle</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="order" items="${orderList}">
                        <tr>
                            <td><strong>#100${order.id}</strong></td>
                            <td>${order.customerName}</td>
                            <td><fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm" /></td>
                            <td><fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="₺"/></td>
                            
                            <td>
                                <c:choose>
                                    <c:when test="${order.status == 'Beklemede'}"><span class="badge bg-warning text-dark">${order.status}</span></c:when>
                                    <c:when test="${order.status == 'Hazırlanıyor'}"><span class="badge bg-primary">${order.status}</span></c:when>
                                    <c:when test="${order.status == 'Kargoya Verildi'}"><span class="badge bg-info text-dark">${order.status}</span></c:when>
                                    <c:when test="${order.status == 'Tamamlandı'}"><span class="badge bg-success">${order.status}</span></c:when>
                                    <c:when test="${order.status == 'İptal Edildi'}"><span class="badge bg-danger">${order.status}</span></c:when>
                                    <c:otherwise><span class="badge bg-secondary">${order.status}</span></c:otherwise>
                                </c:choose>
                            </td>
                            
                            <td>
                                <form action="orders" method="POST" class="d-flex">
                                    <input type="hidden" name="orderId" value="${order.id}">
                                    <select name="status" class="form-select form-select-sm me-2">
                                        <option value="Beklemede" ${order.status == 'Beklemede' ? 'selected' : ''}>Beklemede</option>
                                        <option value="Hazırlanıyor" ${order.status == 'Hazırlanıyor' ? 'selected' : ''}>Hazırlanıyor</option>
                                        <option value="Kargoya Verildi" ${order.status == 'Kargoya Verildi' ? 'selected' : ''}>Kargoya Verildi</option>
                                        <option value="Tamamlandı" ${order.status == 'Tamamlandı' ? 'selected' : ''}>Tamamlandı</option>
                                        <option value="İptal Edildi" ${order.status == 'İptal Edildi' ? 'selected' : ''}>İptal Edildi</option>
                                    </select>
                                    <button type="submit" class="btn btn-sm btn-outline-success">Güncelle</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty orderList}">
                        <tr><td colspan="6" class="text-center p-4 text-muted">Sistemde henüz hiç sipariş yok.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>