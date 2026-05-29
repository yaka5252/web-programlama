package com.eticaret.controller;

import com.eticaret.dao.OrderDAO;
import com.eticaret.model.Order;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {

    private OrderDAO orderDAO;

    @Override
    public void init() {
        orderDAO = new OrderDAO();
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");
        return user != null && "ADMIN".equals(user.getRole());
    }

    // Tüm siparişleri listele (GET İsteği)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("../login.jsp");
            return;
        }

        List<Order> orders = orderDAO.getAllOrders();
        request.setAttribute("orderList", orders);
        request.getRequestDispatcher("orders.jsp").forward(request, response);
    }

    // Sipariş durumunu güncelle (POST İsteği)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("../login.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");
        
        int orderId = Integer.parseInt(request.getParameter("orderId"));
        String status = request.getParameter("status");

        // DAO üzerinden durumu güncelle
        orderDAO.updateOrderStatus(orderId, status);

        // İşlem bitince listeye geri dön
        response.sendRedirect("orders");
    }
}