package com.eticaret.controller;

import com.eticaret.dao.CategoryDAO;
import com.eticaret.dao.ProductDAO;
import com.eticaret.model.Category;
import com.eticaret.model.Product;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/products")
public class AdminProductServlet extends HttpServlet {

    private ProductDAO productDAO;
    private CategoryDAO categoryDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
        categoryDAO = new CategoryDAO();
    }

    private boolean isAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("loggedUser");
        return user != null && "ADMIN".equals(user.getRole());
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("../login.jsp");
            return;
        }

        String action = request.getParameter("action");

        if ("new".equals(action)) {
            // Yeni ürün ekleme sayfasına gidiliyorsa, önce kategorileri çekip forma gönder
            List<Category> categories = categoryDAO.getAllCategories();
            request.setAttribute("categoryList", categories);
            request.getRequestDispatcher("product-form.jsp").forward(request, response);
        } else {
            // Varsayılan olarak tüm ürünleri listele
            List<Product> products = productDAO.getAllProducts();
            request.setAttribute("productList", products);
            request.getRequestDispatcher("products.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect("../login.jsp");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        // Formdan gelen verileri al
        int categoryId = Integer.parseInt(request.getParameter("categoryId"));
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        double price = Double.parseDouble(request.getParameter("price"));
        int stock = Integer.parseInt(request.getParameter("stock"));
        String imageUrl = request.getParameter("imageUrl");
        boolean isActive = request.getParameter("isActive") != null;

        // Basit Form Doğrulama (Sunucu Tarafı - Proje İsteri)
        if (name == null || name.trim().isEmpty() || price <= 0 || stock < 0 || categoryId <= 0) {
            request.setAttribute("errorMessage", "Lütfen geçerli değerler giriniz! Fiyat 0'dan büyük, stok negatif olamaz.");
            // Hata varsa tekrar formu göster (kategorilerle birlikte)
            request.setAttribute("categoryList", categoryDAO.getAllCategories());
            request.getRequestDispatcher("product-form.jsp").forward(request, response);
            return;
        }

        // Ürünü veritabanına kaydet
        Product product = new Product();
        product.setCategoryId(categoryId);
        product.setName(name);
        product.setDescription(description);
        product.setPrice(price);
        product.setStock(stock);
        product.setImageUrl(imageUrl);
        product.setActive(isActive);

        productDAO.addProduct(product);

        // Kayıt başarılıysa listeye geri dön
        response.sendRedirect("products");
    }
}