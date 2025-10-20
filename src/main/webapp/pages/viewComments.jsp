<%@page import="com.blog.dao.BlogOperation"%>
<%@page import="com.blog.dao.CommentOperation"%>
<%@page import="com.blog.model.Blog"%>
<%@page import="com.blog.model.Comment"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Comments</title>
<link rel="stylesheet" type="text/css" href="../css/dashboard.css">
</head>
<body>

<%
    // Get blogId from request parameter
    String blogIdParam = request.getParameter("blogId");
    Blog blog = null;
    List<Comment> comments = null;

    if(blogIdParam != null){
        int blogId = Integer.parseInt(blogIdParam);
        blog = BlogOperation.getBlogById(blogId);
        comments = CommentOperation.getCommentsByBlogId(blogId);
        request.setAttribute("blog", blog);
        request.setAttribute("comments", comments);
    }
%>

<!-- Navbar -->
<div class="navbar">
    <div class="logo">My Blog Dashboard</div>
    <div class="nav-links">
        <a href="dashboard.jsp">Home</a>
        <a href="writeBlog.jsp">Write Blog</a>
        <a href="userProfile.jsp">User Profile</a>
        <a href="logout.jsp">Logout</a>
    </div>
</div>

<c:if test="${not empty blog}">
    <h2>${blog.title}</h2>
    <p style="color:#555; font-size:12px;">
        Published by: <b>${blog.userName != null ? blog.userName : 'Anonymous'}</b>
    </p>
    <div class="blog-content">${blog.content}</div>

    <h3>All Comments:</h3>
    <ul>
        <c:choose>
            <c:when test="${not empty comments}">
                <c:forEach var="comment" items="${comments}">
                    <div class="comment-block">
                    <div class="comment-author">
                        ${comment.userName != null ? comment.userName : 'Anonymous'}
                    </div>
                    <div class="comment-text">
                        ${comment.writeComment}
                    </div>
                </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <li>No comments yet.</li>
            </c:otherwise>
        </c:choose>
    </ul>

    <!-- Add new comment form -->
    <form action="addComment.jsp" method="post">
        <input type="hidden" name="blogId" value="${blog.blogId}">
        <textarea name="writeComment" placeholder="Write a comment..." required></textarea><br>
        <input type="submit" value="Post Comment">
    </form>
</c:if>

<c:if test="${empty blog}">
    <p>Blog not found.</p>
</c:if>

</body>
</html>
