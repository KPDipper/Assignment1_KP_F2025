package com.example.util;

import java.sql.Connection;
import java.sql.PreparedStatement;
import com.example.model.User;

public class UserDAO {
    public static int registerUser(User user) {
        int result = 0;
        try (Connection conn = DBUtil.getConnection()) {
            String sql = "INSERT INTO users (userId, password, name, address, country, zip, email, sex, language, about) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);

            ps.setString(1, user.getUserId());
            ps.setString(2, user.getPassword());
            ps.setString(3, user.getName());
            ps.setString(4, user.getAddress());
            ps.setString(5, user.getCountry());
            ps.setString(6, user.getZip());
            ps.setString(7, user.getEmail());
            ps.setString(8, user.getSex());
            ps.setString(9, user.getLanguage());
            ps.setString(10, user.getAbout());

            result = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return result;
    }
}
