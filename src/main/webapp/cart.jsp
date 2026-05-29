<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sepetim - E-Ticaret Portalı</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<nav class="navbar navbar-expand-lg navbar-dark bg-primary mb-4">
    <div class="container">
        <a class="navbar-brand" href="home">E-Ticaret Portalı</a>
        <a href="home" class="btn btn-outline-light ms-auto">Alışverişe Devam Et</a>
    </div>
</nav>

<div class="container mt-4">
    <h2 class="mb-4">Alışveriş Sepetim</h2>

    <c:choose>
        <c:when test="${empty sessionScope.cart}">
            <div class="alert alert-info text-center p-5">
                <h4>Sepetinizde henüz ürün bulunmamaktadır.</h4>
                <a href="home" class="btn btn-primary mt-3">Hemen Alışverişe Başla</a>
            </div>
        </c:when>
        
        <c:otherwise>
            <div class="table-responsive bg-white p-3 rounded shadow-sm">
                <table class="table align-middle">
                    <thead class="table-light">
                        <tr>
                            <th>Ürün Görseli</th>
                            <th>Ürün Adı</th>
                            <th>Birim Fiyat</th>
                            <th width="150">Adet</th>
                            <th>Ara Toplam</th>
                            <th>İşlem</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set var="grandTotal" value="0" />
                        
                        <c:forEach var="item" items="${sessionScope.cart}">
                            <tr>
                                <td>
                                    <img src="${not empty item.product.imageUrl ? item.product.imageUrl : 'https://via.placeholder.com/50'}" 
                                         alt="${item.product.name}" style="width: 50px; height: 50px; object-fit: cover; border-radius: 5px;">
                                </td>
                                <td>${item.product.name}</td>
                                <td><fmt:formatNumber value="${item.product.price}" type="currency" currencySymbol="₺"/></td>
                                
                                <td>
                                    <form action="cart" method="POST" class="d-flex">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="productId" value="${item.product.id}">
                                        <input type="number" name="quantity" value="${item.quantity}" min="1" max="${item.product.stock}" class="form-control form-control-sm me-2">
                                        <button type="submit" class="btn btn-sm btn-outline-secondary">Yenile</button>
                                    </form>
                                </td>
                                
                                <td class="fw-bold text-success">
                                    <fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="₺"/>
                                </td>
                                
                                <td>
                                    <a href="cart?action=remove&id=${item.product.id}" class="btn btn-sm btn-danger">Kaldır</a>
                                </td>
                            </tr>
                            
                            <c:set var="grandTotal" value="${grandTotal + item.subtotal}" />
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <div class="row mt-4 mb-5">
                <div class="col-md-6 offset-md-6 text-end">
                    <div class="card shadow-sm">
                        <div class="card-body">
                            <h4 class="card-title mb-4">Sepet Özeti</h4>
                            <h3 class="text-success mb-4">
                                Genel Toplam: <fmt:formatNumber value="${grandTotal}" type="currency" currencySymbol="₺"/>
                            </h3>
                            <a href="checkout" class="btn btn-success btn-lg w-100">Siparişi Tamamla</a>
                        </div>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>
</div>

</body>
</html>