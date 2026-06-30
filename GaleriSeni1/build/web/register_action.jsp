<%-- 
    Document   : register_action
    Created on : Dec 17, 2025, 4:50:48 PM
    Author     : Hafirah
--%>

<%@page import="java.sql.*"%>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String nama_lengkap = request.getParameter("nama_lengkap");
    String email = request.getParameter("email");
    String role = request.getParameter("role");
    
    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        
        // Cek username sudah ada
        String sqlCheck = "SELECT id FROM users WHERE username = ?";
        pstmt = con.prepareStatement(sqlCheck);
        pstmt.setString(1, username);
        rs = pstmt.executeQuery();
        
        if (rs.next()) {
            response.sendRedirect("register.jsp?error=username");
            return;
        }
        rs.close();
        pstmt.close();
        
        // Cek email sudah ada
        sqlCheck = "SELECT id FROM users WHERE email = ?";
        pstmt = con.prepareStatement(sqlCheck);
        pstmt.setString(1, email);
        rs = pstmt.executeQuery();
        
        if (rs.next()) {
            response.sendRedirect("register.jsp?error=email");
            return;
        }
        rs.close();
        pstmt.close();
        
        // Insert user baru
        String sqlInsert = "INSERT INTO users (username, password, nama_lengkap, email, role) VALUES (?, ?, ?, ?, ?)";
        pstmt = con.prepareStatement(sqlInsert);
        pstmt.setString(1, username);
        pstmt.setString(2, password);
        pstmt.setString(3, nama_lengkap);
        pstmt.setString(4, email);
        pstmt.setString(5, role);
        
        pstmt.executeUpdate();
        
        response.sendRedirect("register.jsp?success=true");
        
    } catch (Exception e) {
        response.sendRedirect("register.jsp?error=server");
    } finally {
        if (rs != null) rs.close();
        if (pstmt != null) pstmt.close();
        if (con != null) con.close();
    }
%>