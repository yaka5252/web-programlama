<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Siparişlerim - E-Ticaret Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
    <div class="container">
        <a class="navbar-brand" href="home">E-Ticaret Portalı</a>
        <a href="home" class="btn btn-outline-light ms-auto">Alışverişe Dön</a>
    </div>
</nav>

<div class="container mt-4 mb-5">
    <h2 class="mb-4">Geçmiş Siparişlerim</h2>

    <c:choose>
        <c:when test="${empty myOrders}">
            <div class="alert alert-warning text-center p-4">
                <h5>Henüz hiç sipariş vermediniz.</h5>
            </div>
        </c:when>
        <c:otherwise>
            <div class="table-responsive bg-white p-3 rounded shadow-sm">
                <table class="table table-hover align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>Sipariş No</th>
                            <th>Tarih</th>
                            <th>Toplam Tutar</th>
                            <th>Durum</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="order" items="${myOrders}">
                            <tr>
                                <td><strong>#100${order.id}</strong></td>
                                
                                <td>
                                    <fmt:formatDate value="${order.orderDate}" pattern="dd.MM.yyyy HH:mm" />
                                </td>
                                
                                <td>
                                    <fmt:formatNumber value="${order.totalAmount}" type="currency" currencySymbol="₺"/>
                                </td>
                                
                                <td>
                                    <c:choose>
                                        <c:when test="${order.status == 'Beklemede'}">
                                            <span class="badge bg-warning text-dark">${order.status}</span>
                                        </c:when>
                                        <c:when test="${order.status == 'Kargoya Verildi'}">
                                            <span class="badge bg-info text-dark">${order.status}</span>
                                        </c:when>
                                        <c:when test="${order.status == 'Tamamlandı'}">
                                            <span class="badge bg-success">${order.status}</span>
                                        </c:when>
                                        <c:when test="${order.status == 'İptal Edildi'}">
                                            <span class="badge bg-danger">${order.status}</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary">${order.status}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</div>

</body>
</html>