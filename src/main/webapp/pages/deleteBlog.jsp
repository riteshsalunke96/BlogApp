<%@page import="com.blog.dao.BlogOperation"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
String blogIdParam = request.getParameter("blogId");
if(blogIdParam != null){
    try {
        int blogId = Integer.parseInt(blogIdParam);
        int row = BlogOperation.deleteBlog(blogId);

        if(row > 0){
            response.sendRedirect("userProfile.jsp?msg=deleted");
        } else {
            response.sendRedirect("userProfile.jsp?msg=error");
        }
    } catch(Exception e){
        e.printStackTrace();
        response.sendRedirect("userProfile.jsp?msg=error");
    }
} else {
    response.sendRedirect("userProfile.jsp?msg=invalid");
}
%>