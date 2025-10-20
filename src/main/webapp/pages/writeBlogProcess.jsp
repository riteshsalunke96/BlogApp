<%@page import="com.blog.model.User"%>
<%@page import="com.blog.dao.BlogOperation"%>
<%@page import="com.blog.model.Blog"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String title = request.getParameter("title");
    String content = request.getParameter("content");

    User user = (User) session.getAttribute("loggedUser");

    if(title != null && content != null && user.getUserId() != 0){
        Blog blog = new Blog();
        blog.setTitle(title);
        blog.setContent(content);

        int row = BlogOperation.addBlog(blog, user.getUserId());
        if(row > 0){
            response.sendRedirect("dashboard.jsp");
        } else {
            out.println("Failed to add blog.");
        }
    }
%>
