package com.eticaret.controller;

import com.eticaret.dao.UserDAO;
import com.eticaret.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private UserDAO userDAO;

    @Override
    public void init() {
        userDAO = new UserDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        
        // Türkçe karakter sorunu olmaması için encoding ayarı
        request.setCharacterEncoding("UTF-8");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // 1. Kural: E-posta sistemde kayıtlı mı?
        if (userDAO.isEmailExists(email)) {
            request.setAttribute("errorMessage", "Bu e-posta adresi sistemde zaten kayıtlı!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return; // Metodu burada kes
        }

        // 2. Kural: Kullanıcı nesnesini oluştur ve kaydet
        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setEmail(email);
        newUser.setPassword(password);
        newUser.setPhone(phone);
        newUser.setAddress(address);

        boolean isRegistered = userDAO.registerUser(newUser);

        if (isRegistered) {
            // Başarılı kayıt sonrası login sayfasına yönlendirip mesaj gösteriyoruz
            request.setAttribute("successMessage", "Kayıt başarıyla oluşturuldu! Lütfen giriş yapınız.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            // Veritabanı kaynaklı bir hata olursa
            request.setAttribute("errorMessage", "Kayıt işlemi sırasında bir hata oluştu.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}