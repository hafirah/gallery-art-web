package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class proses_005fupload_jsp extends org.apache.jasper.runtime.HttpJspBase
    implements org.apache.jasper.runtime.JspSourceDependent {

  private static final JspFactory _jspxFactory = JspFactory.getDefaultFactory();

  private static java.util.List<String> _jspx_dependants;

  private org.glassfish.jsp.api.ResourceInjector _jspx_resourceInjector;

  public java.util.List<String> getDependants() {
    return _jspx_dependants;
  }

  public void _jspService(HttpServletRequest request, HttpServletResponse response)
        throws java.io.IOException, ServletException {

    PageContext pageContext = null;
    HttpSession session = null;
    ServletContext application = null;
    ServletConfig config = null;
    JspWriter out = null;
    Object page = this;
    JspWriter _jspx_out = null;
    PageContext _jspx_page_context = null;

    try {
      response.setContentType("text/html");
      pageContext = _jspxFactory.getPageContext(this, request, response,
      			null, true, 8192, true);
      _jspx_page_context = pageContext;
      application = pageContext.getServletContext();
      config = pageContext.getServletConfig();
      session = pageContext.getSession();
      out = pageContext.getOut();
      _jspx_out = out;
      _jspx_resourceInjector = (org.glassfish.jsp.api.ResourceInjector) application.getAttribute("com.sun.appserv.jsp.resource.injector");

      out.write('\n');
      out.write('\n');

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

    } catch (Throwable t) {
      if (!(t instanceof SkipPageException)){
        out = _jspx_out;
        if (out != null && out.getBufferSize() != 0)
          out.clearBuffer();
        if (_jspx_page_context != null) _jspx_page_context.handlePageException(t);
        else throw new ServletException(t);
      }
    } finally {
      _jspxFactory.releasePageContext(_jspx_page_context);
    }
  }
}
