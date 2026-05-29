package com.eticaret.controller;

import com.eticaret.dao.ProductDAO;
import com.eticaret.model.CartItem;
import com.eticaret.model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private ProductDAO productDAO;

    @Override
    public void init() {
        productDAO = new ProductDAO();
    }

    // Sepeti görüntüleme (GET isteği)
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        
        // Sepetten ürün silme işlemi
        if ("remove".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("id"));
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            
            if (cart != null) {
                cart.removeIf(item -> item.getProduct().getId() == productId);
                session.setAttribute("cart", cart);
            }
        }
        
        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }

    // Sepete ürün ekleme veya güncelleme (POST isteği)
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        
        // Session'da sepet yoksa yeni bir liste oluştur
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
        }

        if ("add".equals(action) || "update".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));

            boolean exists = false;
            
            // Ürün sepette zaten varsa sadece adedini güncelle
            for (CartItem item : cart) {
                if (item.getProduct().getId() == productId) {
                    // Stok kontrolü yap (mevcut stoktan fazlası eklenemesin)
                    int newQuantity = "add".equals(action) ? item.getQuantity() + quantity : quantity;
                    if (newQuantity <= item.getProduct().getStock()) {
                        item.setQuantity(newQuantity);
                    }
                    exists = true;
                    break;
                }
            }

            // Ürün sepette yoksa listeye yeni olarak ekle
            if (!exists && "add".equals(action)) {
                Product product = productDAO.getProductById(productId);
                if (product != null && product.getStock() >= quantity) {
                    cart.add(new CartItem(product, quantity));
                }
            }
        }

        // Güncel sepeti session'a kaydet ve sepet sayfasına yönlendir
        session.setAttribute("cart", cart);
        response.sendRedirect("cart");
    }
}