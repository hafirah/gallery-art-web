<%-- 
    Document   : prosess_transaksi
    Created on : Dec 17, 2025, 3:06:12 PM
    Author     : Hafirah
--%>

<%-- File: proses_transaksi.jsp --%>
<%@page import="java.sql.*"%>
<%
    // Cek session login
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    int karyaId = Integer.parseInt(request.getParameter("karya_id"));
    int pembeliId = Integer.parseInt(request.getParameter("pembeli_id"));
    double jumlah = Double.parseDouble(request.getParameter("jumlah"));
    String metodePembayaran = request.getParameter("metode_pembayaran");
    String namaBank = request.getParameter("nama_bank");
    String noRekening = request.getParameter("no_rekening");
    
    Connection con = null;
    PreparedStatement pstmt = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        con.setAutoCommit(false); // Mulai transaksi
        
        // 1. Simpan transaksi
        String sql1 = "INSERT INTO transaksi (karya_id, pembeli_id, jumlah, metode_pembayaran, status_pembayaran) " +
                     "VALUES (?, ?, ?, ?, 'pending')";
        pstmt = con.prepareStatement(sql1);
        pstmt.setInt(1, karyaId);
        pstmt.setInt(2, pembeliId);
        pstmt.setDouble(3, jumlah);
        pstmt.setString(4, metodePembayaran);
        pstmt.executeUpdate();
        pstmt.close();
        
        // 2. Update status karya menjadi "terjual"
        String sql2 = "UPDATE karya_seni SET status = 'terjual' WHERE id = ?";
        pstmt = con.prepareStatement(sql2);
        pstmt.setInt(1, karyaId);
        pstmt.executeUpdate();
        pstmt.close();
        
        // Commit transaksi
        con.commit();
        
        // Redirect ke halaman sukses
        response.sendRedirect("transaksi_sukses.jsp?karya_id=" + karyaId);
        
    } catch (Exception e) {
        // Rollback jika error
        if (con != null) con.rollback();
        out.println("Error: " + e.getMessage());
        e.printStackTrace();
    } finally {
        if (pstmt != null) pstmt.close();
        if (con != null) con.close();
    }
%>
