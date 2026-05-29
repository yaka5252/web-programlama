package com.eticaret.controller;

import com.eticaret.dao.OrderDAO;
import com.eticaret.model.CartItem;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/checkout")
public class CheckoutServlet extends HttpServlet {

    private OrderDAO orderDAO;

    @Override
    public void init() {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        
        // Kural 1: Kullanıcı giriş yapmış mı? Yapmamışsa logine yönlendir.
        User loggedUser = (User) session.getAttribute("loggedUser");
        if (loggedUser == null) {
            request.setAttribute("errorMessage", "Sipariş verebilmek için lütfen giriş yapınız.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // Kural 2: Sepet dolu mu?
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            response.sendRedirect("cart");
            return;
        }

        // Sepetin genel toplamını hesapla
        double totalAmount = 0;
        for (CartItem item : cart) {
            totalAmount += item.getSubtotal();
        }

        // DAO'yu çağırarak veritabanı işlemlerini başlat
        boolean isSuccess = orderDAO.placeOrder(loggedUser.getId(), cart, totalAmount);

        if (isSuccess) {
            // Başarılıysa sepeti boşalt ve başarı sayfasına yönlendir
            session.removeAttribute("cart");
            response.sendRedirect("order-success.jsp");
        } else {
            // Bir hata olursa sepet sayfasına uyarı ile döndür
            request.setAttribute("errorMessage", "Sipariş oluşturulurken bir hata oluştu.");
            request.getRequestDispatcher("cart.jsp").forward(request, response);
        }
    }
}