<%@page import="java.sql.*"%>
<%
    // Cek session login
    if (session.getAttribute("role") == null || !session.getAttribute("role").equals("seniman")) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    int senimanId = (Integer) session.getAttribute("user_id");
    int karyaId = 0;
    
    if (request.getParameter("id") != null) {
        karyaId = Integer.parseInt(request.getParameter("id"));
        
        Connection con = null;
        PreparedStatement pstmt = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
            
            // SOFT DELETE: Tandai sebagai deleted, bukan hapus fisik
            String sql = "UPDATE karya_seni SET deleted = 1 WHERE id=? AND seniman_id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, karyaId);
            pstmt.setInt(2, senimanId);
            
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
                response.sendRedirect("seniman_dashboard.jsp?success=deleted");
            } else {
                response.sendRedirect("seniman_dashboard.jsp?error=deletefailed");
            }
            
        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("seniman_dashboard.jsp?error=deleteerror");
        } finally {
            if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
            if (con != null) try { con.close(); } catch(Exception e) {}
        }
    } else {
        response.sendRedirect("seniman_dashboard.jsp");
    }
%>