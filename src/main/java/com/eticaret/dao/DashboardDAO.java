package com.eticaret.dao;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.HashMap;
import java.util.Map;

public class DashboardDAO {
    
    public Map<String, Integer> getStatistics() {
        Map<String, Integer> stats = new HashMap<>();
        String[] queries = {
            "SELECT COUNT(*) FROM products",
            "SELECT COUNT(*) FROM categories",
            "SELECT COUNT(*) FROM users",
            "SELECT COUNT(*) FROM orders",
            "SELECT COUNT(*) FROM orders WHERE status = 'Beklemede'"
        };
        String[] keys = {"productCount", "categoryCount", "userCount", "orderCount", "pendingOrderCount"};
        
        try (Connection con = DBConnection.getConnection();
             Statement st = con.createStatement()) {
            for (int i = 0; i < queries.length; i++) {
                try (ResultSet rs = st.executeQuery(queries[i])) {
                    if (rs.next()) stats.put(keys[i], rs.getInt(1));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stats;
    }
}