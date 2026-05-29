package com.eticaret.controller;

import com.eticaret.dao.DashboardDAO;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.Map;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        User loggedUser = (User) session.getAttribute("loggedUser");

        if (loggedUser == null || !"ADMIN".equals(loggedUser.getRole())) {
            response.sendRedirect("../login.jsp");
            return;
        }

        DashboardDAO dashboardDAO = new DashboardDAO();
        Map<String, Integer> stats = dashboardDAO.getStatistics();
        
        request.setAttribute("stats", stats);
        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}