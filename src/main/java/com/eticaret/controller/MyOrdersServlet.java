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

@WebServlet("/my-orders")
public class MyOrdersServlet extends HttpServlet {

    private OrderDAO orderDAO;

    @Override
    public void init() {
        orderDAO = new OrderDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User loggedUser = (User) session.getAttribute("loggedUser");

        // Güvenlik: Giriş yapmamışsa login'e gönder
        if (loggedUser == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        // Kullanıcının siparişlerini çek ve JSP'ye gönder
        List<Order> myOrders = orderDAO.getOrdersByUserId(loggedUser.getId());
        request.setAttribute("myOrders", myOrders);
        
        request.getRequestDispatcher("my-orders.jsp").forward(request, response);
    }
}