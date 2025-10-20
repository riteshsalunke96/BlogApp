<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Write Blog Page</title>
<link rel="stylesheet" href="../css/writeBlog.css">
</head>
<body>
	<!-- Navbar -->
    <div class="navbar">
        <div class="logo">My Blog Dashboard</div>
        <div class="nav-links">
            <a href="dashboard.jsp">View Blogs</a>
            <a href="userProfile.jsp">User Profile</a>
            <a href="logout.jsp">Logout</a>
        </div>
    </div>

    <!-- Write Blog Form -->
    <div class="container">
        <h2>Write a New Blog</h2>

        <form action="writeBlogProcess.jsp" method="post">
            <label for="title">Blog Title</label>
            <input type="text" id="title" name="title" placeholder="Enter your blog title" required>

            <label for="content">Blog Content</label>
            <textarea id="content" name="content" placeholder="Write your blog content here..." required></textarea>

            <input type="submit" value="Publish Blog">
        </form>

        <div class="back-link">
            <a href="dashboard.jsp">Back to Dashboard</a>
        </div>
    </div>
	
</body>
</html>