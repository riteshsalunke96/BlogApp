<%@page import="com.blog.dao.CommentOperation"%>
<%@page import="com.blog.model.Comment"%>
<%@page import="com.blog.model.Blog"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.dao.BlogOperation"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard Page</title>
<link rel="stylesheet" type="text/css" href="../css/dashboard.css">
</head>
<body>

<%
    List<Blog> blogs = BlogOperation.getAllBlogs();
    for(Blog blog : blogs){
        List<Comment> comments = CommentOperation.getCommentsByBlogId(blog.getBlogId());
        blog.setComments(comments); // directly attach comments to blog object
    }
    request.setAttribute("blogs", blogs);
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

<h2>All Blogs</h2>

<!-- Blog Cards Container -->
<div class="blog-container">
    <c:forEach var="blog" items="${blogs}">
    <div class="blog-card">
        <!-- Author -->
        <div style="text-align:right; font-size:12px; color:#555;">
            Published by: <b>${blog.userName != null ? blog.userName : "Anonymous"}</b>
        </div>

        <div class="blog-title">${blog.title}</div>
        <div class="blog-content">${blog.content}</div>

        <!-- Comment Form -->
        <form action="addComment.jsp" method="post">
            <input type="hidden" name="blogId" value="${blog.blogId}">
            <textarea name="writeComment" placeholder="Write a comment..." required></textarea><br>
            <input type="submit" value="Post Comment">
        </form>

        <!-- Comments -->
        <div class="comments">
            <b>Comments:</b>
            <ul>
                <c:choose>
                    <c:when test="${not empty blog.comments}">
                        <c:forEach var="comment" items="${blog.comments}" begin="0" end="1">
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

            <c:if test="${not empty blog.comments and blog.comments.size() > 2}">
                <form action="viewComments.jsp" method="get">
                    <input type="hidden" name="blogId" value="${blog.blogId}">
                    <input type="submit" value="View All Comments">
                </form>
            </c:if>
        </div>
    </div>
</c:forEach>

</div>
</body>
</html>
