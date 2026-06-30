<%-- approve_transaksi.jsp --%>
<%@page import="java.sql.*"%>
<%
    // Cek session login
    if (session.getAttribute("role") == null || !session.getAttribute("role").equals("admin")) {
        response.sendRedirect("login.jsp?role=admin");
        return;
    }
    
    String id = request.getParameter("id");
    String action = request.getParameter("action");
    
    if (id == null || action == null) {
        response.sendRedirect("persetujuan.jsp");
        return;
    }
    
    Connection con = null;
    PreparedStatement pstmt = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        
        if ("approve".equals(action)) {
            // SETUJUI TRANSAKSI
            String sql = "UPDATE transaksi SET status_pembayaran='lunas' WHERE id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, id);
            
        } else if ("reject".equals(action)) {
            // TOLAK TRANSAKSI
            String sql = "UPDATE transaksi SET status_pembayaran='ditolak' WHERE id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, id);
        }
        
        int result = pstmt.executeUpdate();
        
        if (result > 0) {
            // Redirect ke halaman persetujuan dengan pesan sukses
            response.sendRedirect("persetujuan.jsp?success=1&action=" + action + "&type=transaksi");
        } else {
            response.sendRedirect("persetujuan.jsp?error=1");
        }
        
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
        if (con != null) try { con.close(); } catch(Exception e) {}
    }
%>