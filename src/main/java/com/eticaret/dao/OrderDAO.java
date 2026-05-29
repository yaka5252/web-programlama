package com.eticaret.dao;

import com.eticaret.model.CartItem;
import com.eticaret.model.Order; // Eksik olan import satırımız buydu
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class OrderDAO {

    // 1. Sipariş Oluşturma Metodu
    public boolean placeOrder(int userId, List<CartItem> cartItems, double totalAmount) {
        boolean isSuccess = false;
        Connection con = null;

        try {
            con = DBConnection.getConnection();
            con.setAutoCommit(false); 

            String insertOrderSQL = "INSERT INTO orders (user_id, total_amount, status) VALUES (?, ?, 'Beklemede')";
            PreparedStatement pstOrder = con.prepareStatement(insertOrderSQL, Statement.RETURN_GENERATED_KEYS);
            pstOrder.setInt(1, userId);
            pstOrder.setDouble(2, totalAmount);
            pstOrder.executeUpdate();

            ResultSet rs = pstOrder.getGeneratedKeys();
            int orderId = 0;
            if (rs.next()) {
                orderId = rs.getInt(1);
            }

            String insertItemSQL = "INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal) VALUES (?, ?, ?, ?, ?)";
            String updateStockSQL = "UPDATE products SET stock = stock - ? WHERE id = ?";
            
            PreparedStatement pstItem = con.prepareStatement(insertItemSQL);
            PreparedStatement pstStock = con.prepareStatement(updateStockSQL);

            for (CartItem item : cartItems) {
                pstItem.setInt(1, orderId);
                pstItem.setInt(2, item.getProduct().getId());
                pstItem.setInt(3, item.getQuantity());
                pstItem.setDouble(4, item.getProduct().getPrice());
                pstItem.setDouble(5, item.getSubtotal());
                pstItem.addBatch(); 

                pstStock.setInt(1, item.getQuantity());
                pstStock.setInt(2, item.getProduct().getId());
                pstStock.addBatch();
            }

            pstItem.executeBatch(); 
            pstStock.executeBatch(); 

            con.commit();
            isSuccess = true;

        } catch (SQLException e) {
            try {
                if (con != null) con.rollback(); 
            } catch (SQLException ex) {
                ex.printStackTrace();
            }
            e.printStackTrace();
        } finally {
            try {
                if (con != null) con.setAutoCommit(true);
                if (con != null) con.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
        return isSuccess;
    }

    // 2. Kullanıcının Siparişlerini Getirme Metodu
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        String query = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            
            pst.setInt(1, userId);
            
            try (ResultSet rs = pst.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order();
                    order.setId(rs.getInt("id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setOrderDate(rs.getTimestamp("order_date"));
                    order.setTotalAmount(rs.getDouble("total_amount"));
                    order.setStatus(rs.getString("status"));
                    
                    orders.add(order);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }
    // Admin için tüm siparişleri ve müşteri adlarını getiren metot
    public List<Order> getAllOrders() {
        List<Order> orders = new java.util.ArrayList<>();
        // INNER JOIN ile users tablosundan müşteri adını da çekiyoruz
        String query = "SELECT o.*, u.full_name FROM orders o INNER JOIN users u ON o.user_id = u.id ORDER BY o.order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(query);
             ResultSet rs = pst.executeQuery()) {

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setCustomerName(rs.getString("full_name")); // JOIN'den gelen isim
                order.setOrderDate(rs.getTimestamp("order_date"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setStatus(rs.getString("status"));
                
                orders.add(order);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    // Sipariş durumunu güncelleyen metot
    public boolean updateOrderStatus(int orderId, String status) {
        String query = "UPDATE orders SET status = ? WHERE id = ?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement pst = con.prepareStatement(query)) {
            
            pst.setString(1, status);
            pst.setInt(2, orderId);
            
            int rowsAffected = pst.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}