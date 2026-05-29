package com.eticaret.controller;

import com.eticaret.dao.CategoryDAO;
import com.eticaret.dao.ProductDAO;
import com.eticaret.model.Category;
import com.eticaret.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
        categoryDAO = new CategoryDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String categoryParam = request.getParameter("category");
        List<Product> productList;
        
        // Eğer URL'de bir kategori ID'si varsa sadece o ürünleri çek, yoksa hepsini çek
        if (categoryParam != null && !categoryParam.isEmpty()) {
            int categoryId = Integer.parseInt(categoryParam);
            productList = productDAO.getActiveProductsByCategory(categoryId);
            request.setAttribute("selectedCategoryId", categoryId);
        } else {
            productList = productDAO.getAllActiveProducts();
        }
        
        // Sol menüde göstermek için tüm kategorileri çek
        List<Category> categoryList = categoryDAO.getAllCategories();
        
        request.setAttribute("productList", productList);
        request.setAttribute("categoryList", categoryList);
        
        request.getRequestDispatcher("home.jsp").forward(request, response);
    }
}