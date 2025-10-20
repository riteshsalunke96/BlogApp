<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
     <%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<link rel="stylesheet" type="text/css" href="../css/login.css">
</head>
<body>
 <div class="form-container">
        <h2>Login</h2>
`			<!-- Error / Success messages -->
            <c:if test="${not empty sessionScope.loginErrorMsg}">
                <div class="custom-error">${sessionScope.loginErrorMsg}</div>
                <c:remove var="loginErrorMsg" scope="session"/>
            </c:if>
            <c:if test="${not empty sessionScope.registerSuccessMsg}">
                <div class="custom-success">${sessionScope.registerSuccessMsg}</div>
                <c:remove var="registerErrorMsg" scope="session"/>
            </c:if>
        <form action="loginProcess.jsp" method="post">
            
            <label>Email :</label>
            <input type="email" name="email" placeholder="Enter your email" required>

            <label>Password:</label>
            <input type="password" name="password" placeholder="Enter your password" required>
			
			<div class="error-message">
                <% 
                String errorMessage = (String) session.getAttribute("errorMessage");
                	if(errorMessage != null){
                		System.out.println(errorMessage);
                		out.println("<h3>"+errorMessage+"</h3>");
                		session.removeAttribute("errorMessage");
                	}
                %>
            </div>
            
            <button type="submit">Login</button>

        </form>

        <div class="link-container">
            Don't have an account? <a href="register.jsp">Register here</a>
        </div>   
</body>
</html>