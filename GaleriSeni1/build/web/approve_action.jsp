<%-- approve_karya.jsp --%>
<%@page import="java.sql.*"%>
<%
    String id = request.getParameter("id");
    String action = request.getParameter("action");
    
    Connection con = null;
    PreparedStatement pstmt = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        
        if ("approve".equals(action)) {
            // SETUJUI - isi tanggal_disetujui
            String sql = "UPDATE karya_seni SET status='approved', tanggal_disetujui=NOW() WHERE id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, id);
        } else if ("reject".equals(action)) {
            // TOLAK - isi tanggal_ditolak dan alasan_penolakan
            String alasan = request.getParameter("alasan");
            if (alasan == null) alasan = "Tidak memenuhi kriteria";
            
            String sql = "UPDATE karya_seni SET status='rejected', tanggal_ditolak=NOW(), alasan_penolakan=? WHERE id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, alasan);
            pstmt.setString(2, id);
        }
        
        pstmt.executeUpdate();
        response.sendRedirect("admin_dashboard.jsp");
        
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
        if (con != null) try { con.close(); } catch(Exception e) {}
    }
%>