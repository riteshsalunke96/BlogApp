<%@page import="com.blog.dao.BlogOperation"%>
<%@page import="com.blog.model.Blog"%>
<%@page import="com.blog.model.User"%>
<%@page import="java.util.List"%>
<%@page import="com.blog.dao.UserOperation"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>
<link rel="stylesheet" type="text/css" href="../css/userProfile.css">
</head>
<body>
<%
    User currentUser = (User) session.getAttribute("loggedUser");
    if(currentUser != null){
        List<Blog> userBlogs = BlogOperation.getBlogsByUserId(currentUser.getUserId());
        request.setAttribute("userBlogs", userBlogs);
        request.setAttribute("currentUser", currentUser);
    }
%>
<div class="navbar">
    <div class="logo">My Blog Dashboard</div>
    <div class="nav-links">
        <a href="dashboard.jsp">Home</a>
        <a href="writeBlog.jsp">Write Blog</a>
        <a href="userProfile.jsp">User Profile</a>
        <a href="logout.jsp">Logout</a>
    </div>
</div>
<h1 style="text-align:center; margin-top:20px;">User Profile</h1>
<div class="profile-container">
    <c:if test="${not empty currentUser}">
        <div class="profile-info">
            <h2>${currentUser.name}</h2>
            <p><b>Email:</b> ${currentUser.email}</p>
        </div>

        <h3>Your Blogs:</h3>
        <c:choose>
            <c:when test="${not empty userBlogs}">
                <c:forEach var="blog" items="${userBlogs}">
                    <div class="blog-card">
                        <div class="blog-title">${blog.title}</div>
                        <div class="blog-content">${blog.content}</div>
                        <%-- <small>Published on: ${blog.createdAt}</small> --%>
                        
                        <!-- Update and Delete Buttons -->
                        <div class="blog-actions" style="margin-top:10px;">
                            <form action="updateBlog.jsp" method="get" style="display:inline;">
                                <input type="hidden" name="blogId" value="${blog.blogId}">
                                <input type="submit" value="Update">
                            </form>
                            
                            <form action="deleteBlog.jsp" method="post" style="display:inline;">
                                <input type="hidden" name="blogId" value="${blog.blogId}">
                                <input type="submit" value="Delete" onclick="return confirm('Are you sure you want to delete this blog?');">
                            </form>
                        </div>
                    </div>
                </c:forEach>
            </c:when>
            <c:otherwise>
                <p>You have not published any blogs yet.</p>
            </c:otherwise>
        </c:choose>
    </c:if>

    <c:if test="${empty currentUser}">
        <p>Please <a href="login.jsp">login</a> to view your profile.</p>
    </c:if>
</div>

</body>
</html>
