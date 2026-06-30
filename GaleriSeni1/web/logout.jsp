<%-- 
    Document   : logout
    Created on : Dec 17, 2025, 3:07:05 PM
    Author     : Hafirah
--%>

<%-- File: logout.jsp --%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    // Hapus semua session
    session.invalidate();
    // Redirect ke login
    response.sendRedirect("login.jsp");
%>
