<%-- approve_karya.jsp --%>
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
        
        // Gunakan nilai ENUM yang sesuai
        if ("approve".equals(action)) {
            // Nilai ENUM: 'disetujui' (bukan 'approved')
            String sql = "UPDATE karya_seni SET status='disetujui' WHERE id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, Integer.parseInt(id));
            
        } else if ("reject".equals(action)) {
            // Nilai ENUM: 'ditolak' (bukan 'rejected')
            String sql = "UPDATE karya_seni SET status='ditolak' WHERE id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, Integer.parseInt(id));
        }
        
        int result = pstmt.executeUpdate();
        
        if (result > 0) {
            response.sendRedirect("persetujuan.jsp?success=1&action=" + action + "&type=karya");
        } else {
            response.sendRedirect("persetujuan.jsp?error=1");
        }
        
    } catch(Exception e) {
        out.println("Error: " + e.getMessage());
        e.printStackTrace();
    } finally {
        if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
        if (con != null) try { con.close(); } catch(Exception e) {}
    }
%>