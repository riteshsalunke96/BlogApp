package com.blog.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.blog.jdbc.connection.DBConnection;
import com.blog.model.Blog;

public class BlogOperation {

    // Add a new blog
    public static int addBlog(Blog blog, int userId) {
        int row = 0;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "INSERT INTO blogs (title, content, user_id) VALUES (?, ?, ?)";
            PreparedStatement psmt = con.prepareStatement(sql);
            psmt.setString(1, blog.getTitle());
            psmt.setString(2, blog.getContent());
            psmt.setInt(3, userId);
            row = psmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return row;
    }

    // Get all blogs with author name
    public static List<Blog> getAllBlogs() {
        List<Blog> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT b.id AS blog_id, b.title, b.content, u.name AS user_name " +
                         "FROM blogs b " +
                         "LEFT JOIN users u ON b.user_id = u.id " +
                         "ORDER BY b.created_at DESC";
            PreparedStatement psmt = con.prepareStatement(sql);
            ResultSet rs = psmt.executeQuery();
            while (rs.next()) {
                Blog blog = new Blog();
                blog.setBlogId(rs.getInt("blog_id"));
                blog.setTitle(rs.getString("title"));
                blog.setContent(rs.getString("content"));
                blog.setUserName(rs.getString("user_name"));
                list.add(blog);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    // Get a blog by ID
    public static Blog getBlogById(int blogId) {
        Blog blog = null;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT b.id AS blog_id, b.title, b.content, u.name AS user_name " +
                         "FROM blogs b " +
                         "LEFT JOIN users u ON b.user_id = u.id " +
                         "WHERE b.id = ?";
            PreparedStatement psmt = con.prepareStatement(sql);
            psmt.setInt(1, blogId);
            ResultSet rs = psmt.executeQuery();
            if (rs.next()) {
                blog = new Blog();
                blog.setBlogId(rs.getInt("blog_id"));
                blog.setTitle(rs.getString("title"));
                blog.setContent(rs.getString("content"));
                blog.setUserName(rs.getString("user_name"));
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return blog;
    }

    // Update blog
    public static int updateBlog(Blog blog) {
        int row = 0;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "UPDATE blogs SET title = ?, content = ? WHERE id = ?";
            PreparedStatement psmt = con.prepareStatement(sql);
            psmt.setString(1, blog.getTitle());
            psmt.setString(2, blog.getContent());
            psmt.setInt(3, blog.getBlogId());
            row = psmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return row;
    }

    // Delete blog
    public static int deleteBlog(int blogId) {
        int row = 0;
        try (Connection con = DBConnection.getConnection()) {
            String sql = "DELETE FROM blogs WHERE id = ?";
            PreparedStatement psmt = con.prepareStatement(sql);
            psmt.setInt(1, blogId);
            row = psmt.executeUpdate();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return row;
    }

    // Get blogs by a specific user
    public static List<Blog> getBlogsByUserId(int userId) {
        List<Blog> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT id AS blog_id, title, content, created_at " +
                         "FROM blogs WHERE user_id = ? ORDER BY created_at DESC";
            PreparedStatement psmt = con.prepareStatement(sql);
            psmt.setInt(1, userId);
            ResultSet rs = psmt.executeQuery();
            while (rs.next()) {
                Blog blog = new Blog();
                blog.setBlogId(rs.getInt("blog_id"));
                blog.setTitle(rs.getString("title"));
                blog.setContent(rs.getString("content"));
                list.add(blog);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
