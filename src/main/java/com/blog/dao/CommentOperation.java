package com.blog.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.blog.jdbc.connection.DBConnection;
import com.blog.model.Comment;

public class CommentOperation {
	public static int addComment(int blogId, int userId, String commentText) {
	    int row = 0;
	    try (Connection con = DBConnection.getConnection()) {
	        String sql = "INSERT INTO comments (blog_id, user_id, comment) VALUES (?, ?, ?)";
	        PreparedStatement ps = con.prepareStatement(sql);
	        ps.setInt(1, blogId);
	        ps.setInt(2, userId);
	        ps.setString(3, commentText);
	        row = ps.executeUpdate();
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return row;
	}



    // Get comments by blog ID
    public static List<Comment> getCommentsByBlogId(int blogId) {
        List<Comment> list = new ArrayList<>();
        try (Connection con = DBConnection.getConnection()) {
            String sql = "SELECT c.id, c.comment, u.name AS user_name " +
                         "FROM comments c " +
                         "LEFT JOIN users u ON c.user_id = u.id " +
                         "WHERE c.blog_id = ? " +
                         "ORDER BY c.created_at DESC";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, blogId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Comment c = new Comment();
                c.setCommentId(rs.getInt("id"));          // your PK
                c.setWriteComment(rs.getString("comment")); // comment text
                c.setUserName(rs.getString("user_name"));   // author
                list.add(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
