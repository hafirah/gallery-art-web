<%-- 
    Document   : prosess_persetujuan
    Created on : Dec 17, 2025, 3:00:12 PM
    Author     : Hafirah
--%>

<%-- File: proses_persetujuan.jsp --%>
<%@page import="java.sql.*"%>
<%
    // Cek session login
    if (session.getAttribute("role") == null || !session.getAttribute("role").equals("admin")) {
        response.sendRedirect("login.jsp?role=admin");
        return;
    }
    
    String action = request.getParameter("action");
    int karyaId = Integer.parseInt(request.getParameter("karya_id"));
    int adminId = Integer.parseInt(request.getParameter("admin_id"));
    String alasan = request.getParameter("alasan");
    
    Connection con = null;
    PreparedStatement pstmt = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        
        // Update status karya
        String status = action.equals("approve") ? "disetujui" : "ditolak";
        String sql1 = "UPDATE karya_seni SET status = ? WHERE id = ?";
        pstmt = con.prepareStatement(sql1);
        pstmt.setString(1, status);
        pstmt.setInt(2, karyaId);
        pstmt.executeUpdate();
        pstmt.close();
        
        // Simpan riwayat persetujuan
        String sql2 = "INSERT INTO persetujuan_karya (karya_id, admin_id, status, alasan) VALUES (?, ?, ?, ?)";
        pstmt = con.prepareStatement(sql2);
        pstmt.setInt(1, karyaId);
        pstmt.setInt(2, adminId);
        pstmt.setString(3, status);
        pstmt.setString(4, alasan);
        pstmt.executeUpdate();
        
        response.sendRedirect("persetujuan.jsp?success=" + action);
        
    } catch (Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (pstmt != null) pstmt.close();
        if (con != null) con.close();
    }
%>