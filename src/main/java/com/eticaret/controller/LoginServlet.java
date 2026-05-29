package com.eticaret.controller;

import com.eticaret.dao.UserDAO;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

// Bu etiket sayesinde web.xml'e gitmeden bu sınıfı "/login" adresine bağlıyoruz
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    
    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    // Kullanıcı /login adresine direkt girerse login.jsp sayfasını göster
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    // login.jsp'deki form POST edildiğinde burası çalışır
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Formdan gelen 'name' etiketli verileri alıyoruz
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        // DAO üzerinden veritabanı sorgusu yapıyoruz
        User user = userDAO.loginUser(email, password);

        if (user != null) {
            // Kullanıcı bulundu! Session (Oturum) başlatıyoruz.
            HttpSession session = request.getSession();
            session.setAttribute("loggedUser", user);

            // Proje isterlerindeki rol kontrolü: Admin mi, müşteri mi?
            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect("admin/dashboard.jsp"); // Yönetici paneline git
            } else {
                response.sendRedirect("index.jsp"); // Ana sayfaya git
            }
        } else {
            // Kullanıcı bulunamadı, hata mesajı ayarlayıp sayfayı geri yüklüyoruz
            request.setAttribute("errorMessage", "E-posta veya şifre hatalı!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}