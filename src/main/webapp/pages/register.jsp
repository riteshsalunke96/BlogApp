<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Page</title>
<link rel="stylesheet" type="text/css" href="../css/register.css">
</head>
<body>
<div class="form-container">
        <h2>Register</h2>
		<!-- JSTL error message display -->
    		<c:if test="${not empty sessionScope.registerErrorMsg}">
        		<div class="custom-error">${sessionScope.registerErrorMsg}</div>
        		<c:remove var="registerErrorMsg" scope="session"/>
    		</c:if>
        <form action="registerProcess.jsp" method="post">

            <label>Name :</label>
            <input type="text" name="name" placeholder="Enter your name" required>
            
            <label>Email :</label>
            <input type="email" name="email" placeholder="Enter your email" required>

            <label>Password :</label>
            <input type="password" name="password" placeholder="Enter your password" required>

            <button type="submit">Register</button>
			
        </form>
        
        <div class="link-container">
        	Already have an account? <a href="login.jsp">Login here</a>
        </div>
</body>
</html>