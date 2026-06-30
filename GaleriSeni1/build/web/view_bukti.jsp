<%@page import="java.sql.*"%>
<%@page import="java.util.Base64"%>
<%
    String transaksi_id = request.getParameter("id");
    
    if (transaksi_id == null) {
        out.println("Transaksi tidak ditemukan");
        return;
    }
    
    Connection con = null;
    PreparedStatement pstmt = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        
        String sql = "SELECT bukti_file, file_type FROM transaksi WHERE id=?";
        pstmt = con.prepareStatement(sql);
        pstmt.setString(1, transaksi_id);
        ResultSet rs = pstmt.executeQuery();
        
        if (rs.next()) {
            byte[] fileBytes = rs.getBytes("bukti_file");
            String fileType = rs.getString("file_type");
            
            if (fileBytes != null) {
                // Convert bytes to base64
                String base64Image = Base64.getEncoder().encodeToString(fileBytes);
                
                // Set content type
                response.setContentType(fileType);
                
                // Write image to response
                response.getOutputStream().write(fileBytes);
                return;
            }
        }
        
        // Jika tidak ada gambar, tampilkan placeholder
        response.sendRedirect("https://via.placeholder.com/400x300/9c88ff/ffffff?text=Bukti+Tidak+Tersedia");
        
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
        if (con != null) try { con.close(); } catch(Exception e) {}
    }
%>