<%@page import="com.blog.dao.BlogOperation"%>
<%@page import="com.blog.model.Blog"%>
<%@page import="com.blog.model.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String blogIdParam = request.getParameter("blogId");
    String title = request.getParameter("title");
    String content = request.getParameter("content");

    User user = (User) session.getAttribute("loggedUser");

    if(blogIdParam != null && title != null && content != null && user != null){
        int blogId = Integer.parseInt(blogIdParam);
        Blog blog = new Blog();
        blog.setBlogId(blogId);
        blog.setTitle(title);
        blog.setContent(content);

        int row = BlogOperation.updateBlog(blog);

        if(row > 0){
            response.sendRedirect("userProfile.jsp?msg=updated");
        } else {
            out.println("Failed to update blog.");
        }
    } else {
        response.sendRedirect("userProfile.jsp?msg=invalid");
    }
%>
