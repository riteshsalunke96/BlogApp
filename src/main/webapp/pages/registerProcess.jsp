<%@page import="com.blog.dao.UserOperation"%>
<%@page import="com.blog.model.User"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Process Page</title>
</head>
<body>
	<%
        String name = request.getParameter("name");        	
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        	
		if(email != null && password != null && !email.trim().isEmpty() && !password.trim().isEmpty()){
        		
    	    User user = new User();
    	    user.setName(name);
       	    user.setEmail(email);
    	    user.setPassword(password);
    	     
    	    int row = UserOperation.registerUser(user);
    		
    	    if (row > 0) {
        	    session.setAttribute("registerSuccessMsg", "User registered successfully! ");
        	    request.getRequestDispatcher("login.jsp").forward(request, response);
        	} else {
        	    session.setAttribute("registerErrorMsg", "User registration failed. Try again.");
        	    request.getRequestDispatcher("register.jsp").forward(request, response);
        	}
		}
	%>
</body>
</html>