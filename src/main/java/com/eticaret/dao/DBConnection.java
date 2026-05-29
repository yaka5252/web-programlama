package com.eticaret.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    // Veritabanı URL'si, kullanıcı adı ve şifreni kendi PostgreSQL ayarlarına göre güncelle
    private static final String URL = "jdbc:postgresql://localhost:5432/eticaret_db";
    private static final String USER = "postgres"; // Kendi psql kullanıcı adın
    private static final String PASSWORD = "1234"; // Kendi psql şifren

    public static Connection getConnection() {
        Connection connection = null;
        try {
            // PostgreSQL sürücüsünü yüklüyoruz
            Class.forName("org.postgresql.Driver");
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException | SQLException e) {
            System.out.println("Veritabanı bağlantı hatası!");
            e.printStackTrace();
        }
        return connection;
    }
}