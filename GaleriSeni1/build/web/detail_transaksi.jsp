<%@page import="java.sql.*"%>
<%
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String user_id = session.getAttribute("user_id").toString();
    String transaksi_id = request.getParameter("id");
    
    if (transaksi_id == null) {
        response.sendRedirect("visitor_dashboard.jsp?error=Transaksi tidak ditemukan");
        return;
    }
    
    Connection con = null;
    PreparedStatement pstmt = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        
        String sql = "SELECT t.*, k.*, u.nama_lengkap as penjual, " +
                    "CASE t.status_pembayaran " +
                    "  WHEN 'lunas' THEN 'Lunas' " +
                    "  WHEN 'ditolak' THEN 'Ditolak' " +
                    "  WHEN 'pending' THEN 'Menunggu Verifikasi' " +
                    "  ELSE t.status_pembayaran " +
                    "END as status_text " +
                    "FROM transaksi t " +
                    "JOIN karya_seni k ON t.karya_id = k.id " +
                    "JOIN users u ON k.user_id = u.id " +
                    "WHERE t.id=? AND t.pembeli_id=?";
        
        pstmt = con.prepareStatement(sql);
        pstmt.setString(1, transaksi_id);
        pstmt.setString(2, user_id);
        ResultSet rs = pstmt.executeQuery();
        
        if (!rs.next()) {
            response.sendRedirect("visitor_dashboard.jsp?error=Transaksi tidak ditemukan");
            return;
        }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Detail Transaksi</title>
    <%-- ... styling ... --%>
</head>
<body>
    <div class="container">
        <%-- Tampilkan detail transaksi --%>
    </div>
</body>
</html>
<%
    } catch(Exception e) {
        response.sendRedirect("visitor_dashboard.jsp?error=" + e.getMessage());
    }
%>