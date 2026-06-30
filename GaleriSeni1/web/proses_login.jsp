<%-- 
    Document   : proses_login
    Created on : Dec 17, 2025, 2:49:11 PM
    Author     : Hafirah
--%>

<%-- File: proses_login.jsp --%>
<%@page import="java.sql.*"%>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String role = request.getParameter("role");
    
    // Koneksi database
    Connection con = null;
    PreparedStatement pstmt = null;
    ResultSet rs = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        
        String sql = "SELECT * FROM users WHERE username = ? AND password = ? AND role = ?";
        pstmt = con.prepareStatement(sql);
        pstmt.setString(1, username);
        pstmt.setString(2, password);
        pstmt.setString(3, role);
        
        rs = pstmt.executeQuery();
        
        if (rs.next()) {
            // Login berhasil
            session.setAttribute("user_id", rs.getInt("id"));
            session.setAttribute("username", rs.getString("username"));
            session.setAttribute("nama_lengkap", rs.getString("nama_lengkap"));
            session.setAttribute("role", rs.getString("role"));
            
            if (role.equals("admin")) {
                response.sendRedirect("admin_dashboard.jsp");
            } else {
                response.sendRedirect("seniman_dashboard.jsp");
            }
        } else {
            // Login gagal
            response.sendRedirect("login.jsp?error=1&role=" + role);
        }
        
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (rs != null) rs.close();
        if (pstmt != null) pstmt.close();
        if (con != null) con.close();
    }
%>
