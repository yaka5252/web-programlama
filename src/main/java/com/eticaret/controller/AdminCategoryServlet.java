package com.eticaret.controller;

import com.eticaret.dao.CategoryDAO;
import com.eticaret.model.Category;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/categories")
public class AdminCategoryServlet extends HttpServlet {

    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        categoryDAO = new CategoryDAO();
    }

    // Güvenlik Kontrolü Metodu
    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");
        return user != null && "ADMIN".equals(user.getRole());
    }

    // Kategorileri listeleme (GET İsteği)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("../login.jsp");
            return;
        }

        List<Category> categoryList = categoryDAO.getAllCategories();
        request.setAttribute("categoryList", categoryList);
        request.getRequestDispatcher("categories.jsp").forward(request, response);
    }

    // Yeni kategori ekleme (POST İsteği)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("../login.jsp");
            return;
        }
        
        request.setCharacterEncoding("UTF-8"); // Türkçe karakter desteği

        String name = request.getParameter("name");
        String description = request.getParameter("description");
        boolean isActive = request.getParameter("isActive") != null; // Checkbox seçiliyse true

        Category category = new Category();
        category.setName(name);
        category.setDescription(description);
        category.setActive(isActive);

        categoryDAO.addCategory(category);

        // İşlem bittikten sonra tekrar GET metoduna (listelemeye) yönlendir
        response.sendRedirect("categories");
    }
}