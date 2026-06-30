<%-- File: koneksi.jsp --%>
<%@page import="java.sql.*"%>
<%
    Connection con = null;
    Statement stmt = null;
    ResultSet rs = null;
    
    String url = "jdbc:mysql://localhost:3306/galeri_seni";
    String user = "root";
    String password = "";
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection(url, user, password);
    } catch (Exception e) {
        out.println("Error koneksi: " + e.getMessage());
    }
%>