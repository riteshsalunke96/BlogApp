<%@page import="com.blog.dao.UserOperation"%>
<%@page import="com.blog.model.User"%>
<%@page import="com.blog.model.Login"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    if(email == null || email.isEmpty() || password == null || password.isEmpty()) {
        session.setAttribute("loginErrorMsg", "Please enter both email and password.");
        request.getRequestDispatcher("login.jsp").forward(request, response);
        return;
    }

    Login login = new Login();
    login.setEmail(email.trim());
    login.setPassword(password.trim());

    User user = UserOperation.login(login);

    if(user != null) {  // Login succeeded
        session.setAttribute("loggedUser", user);
        session.setAttribute("fullName", user.getName());
        session.setAttribute("email", user.getEmail());
        response.sendRedirect("dashboard.jsp");
    } else {  // Login failed
        session.setAttribute("loginErrorMsg", "Invalid email or password!");
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }
%>
