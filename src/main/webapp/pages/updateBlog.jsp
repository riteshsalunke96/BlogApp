<%@page import="com.blog.dao.BlogOperation"%>
<%@page import="com.blog.model.Blog"%>
<%@page import="com.blog.model.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    // Get blogId from request
    String blogIdParam = request.getParameter("blogId");
    Blog blog = null;
    if(blogIdParam != null){
        int blogId = Integer.parseInt(blogIdParam);
        blog = BlogOperation.getBlogById(blogId);
    }

    if(blog == null){
        out.println("<h3>Blog not found.</h3>");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Blog</title>
<link rel="stylesheet" href="../css/writeBlog.css">
</head>
<body>
    <div class="navbar">
        <div class="logo">My Blog Dashboard</div>
        <div class="nav-links">
            <a href="dashboard.jsp">View Blogs</a>
            <a href="userProfile.jsp">User Profile</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>

    <div class="container">
        <h2>Update Blog</h2>

        <form action="updateBlogProcess.jsp" method="post">
            <input type="hidden" name="blogId" value="<%= blog.getBlogId() %>">

            <label for="title">Blog Title</label>
            <input type="text" id="title" name="title" value="<%= blog.getTitle() %>" required>

            <label for="content">Blog Content</label>
            <textarea id="content" name="content" required><%= blog.getContent() %></textarea>

            <input type="submit" value="Update Blog">
        </form>

        <div class="back-link">
            <a href="userProfile.jsp">Back to Profile</a>
        </div>
    </div>
</body>
</html>
