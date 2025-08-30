package com.eventhub.dao;
import com.eventhub.model.User;
import com.eventhub.util.DBUtil;

import java.sql.*;

public class UserDao {

    // Save a new user (Register)
    public boolean registerUser(User user) {
        String sql = "INSERT INTO userdata(name, email, phone, `password`) VALUES(?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPhone());
            ps.setString(4, user.getPassword());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Validate login
    public User loginUser(String email, String password) {
        String sql = "SELECT * FROM userdata WHERE email=? AND `password`=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                return user; // user found
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null; // user not found
    }
}
