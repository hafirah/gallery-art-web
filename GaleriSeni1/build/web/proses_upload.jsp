<%-- proses_upload.jsp --%>
<%@page import="java.sql.*"%>
<%
    // 1. CEK SESSION
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    // 2. AMBIL DATA
    String user_id = session.getAttribute("user_id").toString();
    String transaksi_id = request.getParameter("transaksi_id");
    
    // 3. VALIDASI SEDERHANA
    if (transaksi_id == null || transaksi_id.trim().isEmpty()) {
        response.sendRedirect("visitor_dashboard.jsp?error=ID+tidak+valid");
        return;
    }
    
    // 4. PROSES DATABASE
    Connection con = null;
    PreparedStatement pstmt = null;
    
    try {
        // Koneksi database
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        
        // CEK: Transaksi milik user ini?
        String checkSql = "SELECT id FROM transaksi WHERE id = ? AND pembeli_id = ?";
        pstmt = con.prepareStatement(checkSql);
        pstmt.setInt(1, Integer.parseInt(transaksi_id));
        pstmt.setInt(2, Integer.parseInt(user_id));
        ResultSet rs = pstmt.executeQuery();
        
        if (!rs.next()) {
            response.sendRedirect("visitor_dashboard.jsp?error=Transaksi+bukan+milik+anda");
            return;
        }
        
        rs.close();
        pstmt.close();
        
        // UPDATE: Tandai sudah upload bukti
        String updateSql = "UPDATE transaksi SET " +
                          "bukti_file = 'UPLOADED_" + System.currentTimeMillis() + "', " +
                          "bukti_type = 'image/jpeg', " +
                          "tanggal_upload_bukti = NOW() " +
                          "WHERE id = ?";
        
        pstmt = con.prepareStatement(updateSql);
        pstmt.setInt(1, Integer.parseInt(transaksi_id));
        
        int result = pstmt.executeUpdate();
        
        // 5. RESPONSE
        if (result > 0) {
            // SUKSES
            response.sendRedirect("visitor_dashboard.jsp?success=Bukti+berhasil+diupload!");
        } else {
            // GAGAL
            response.sendRedirect("visitor_dashboard.jsp?error=Upload+gagal");
        }
        
    } catch(Exception e) {
        // ERROR HANDLING
        e.printStackTrace();
        response.sendRedirect("visitor_dashboard.jsp?error=Server+error");
    } finally {
        // CLEANUP
        if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
        if (con != null) try { con.close(); } catch(Exception e) {}
    }
%>