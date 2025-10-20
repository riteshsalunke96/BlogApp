<%@page import="com.blog.model.User"%>
<%@page import="com.blog.dao.CommentOperation"%>
<%@page import="com.blog.model.Comment"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String writeComment = request.getParameter("writeComment");
    String blogIdParam = request.getParameter("blogId");

    User user = (User) session.getAttribute("loggedUser");
    String userName = "Anonymous";

    if (user != null) {
        userName = user.getName();
    }
    if(writeComment != null && blogIdParam != null && user != null) {
        int blogId = Integer.parseInt(blogIdParam);
        Comment comment = new Comment();
        comment.setWriteComment(writeComment);
        comment.setUserName(userName);

        int row = CommentOperation.addComment(blogId, user.getUserId(), writeComment);
        if(row > 0) {
            response.sendRedirect("dashboard.jsp");
        } else {
            out.println("Failed to add comment.");
        }
    } else {
        out.println("Comment or user information missing.");
    }
%>
