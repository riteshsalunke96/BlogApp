package com.blog.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.blog.jdbc.connection.DBConnection;
import com.blog.model.User;
import com.blog.model.Login;

public class UserOperation {

    public static int registerUser(User user) {
        int row = 0;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO users(name, email, password) VALUES(?,?,?)";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, user.getName().trim());
            ps.setString(2, user.getEmail().trim());
            ps.setString(3, user.getPassword().trim());
            row = ps.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return row;
    }

    public static User login(Login login) {
        User user = null;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT * FROM users WHERE email=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, login.getEmail().trim());
            ps.setString(2, login.getPassword().trim());
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                user = new User(
                    rs.getInt("id"),       // correct column
                    rs.getString("name"),  // correct column
                    rs.getString("email"),
                    rs.getString("password")
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }
}
