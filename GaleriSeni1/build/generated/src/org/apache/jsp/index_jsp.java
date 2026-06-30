package org.apache.jsp;

import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.jsp.*;
import java.sql.*;

public final class index_jsp extends org.apache.jasper.runtime.HttpJspBase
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

      out.write("\n");
      out.write("<!DOCTYPE html>\n");
      out.write("<html>\n");
      out.write("<head>\n");
      out.write("    <meta charset=\"UTF-8\">\n");
      out.write("    <title>Galeri Seni Modern - Home</title>\n");
      out.write("    <link rel=\"stylesheet\" href=\"style.css\">\n");
      out.write("    <link rel=\"stylesheet\" href=\"https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css\">\n");
      out.write("    <style>\n");
      out.write("        .hero {\n");
      out.write("            background: linear-gradient(135deg, #9c88ff, #e1b0ff);\n");
      out.write("            color: white;\n");
      out.write("            padding: 80px 20px;\n");
      out.write("            text-align: center;\n");
      out.write("            border-radius: 20px;\n");
      out.write("            margin-bottom: 40px;\n");
      out.write("        }\n");
      out.write("        .features {\n");
      out.write("            display: grid;\n");
      out.write("            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));\n");
      out.write("            gap: 20px;\n");
      out.write("            margin: 40px 0;\n");
      out.write("        }\n");
      out.write("        .feature-card {\n");
      out.write("            background: white;\n");
      out.write("            padding: 30px;\n");
      out.write("            border-radius: 15px;\n");
      out.write("            text-align: center;\n");
      out.write("            box-shadow: 0 5px 15px rgba(0,0,0,0.1);\n");
      out.write("            transition: transform 0.3s;\n");
      out.write("        }\n");
      out.write("        .feature-card:hover {\n");
      out.write("            transform: translateY(-10px);\n");
      out.write("        }\n");
      out.write("        .feature-icon {\n");
      out.write("            font-size: 48px;\n");
      out.write("            color: #9c88ff;\n");
      out.write("            margin-bottom: 20px;\n");
      out.write("        }\n");
      out.write("    </style>\n");
      out.write("</head>\n");
      out.write("<body>\n");
      out.write("    <div class=\"container\">\n");
      out.write("        <nav class=\"navbar\">\n");
      out.write("            <div class=\"logo\">\n");
      out.write("                <i class=\"fas fa-palette\" style=\"color: #9c88ff; font-size: 28px;\"></i>\n");
      out.write("                <h1>Galeri Seni Modern</h1>\n");
      out.write("            </div>\n");
      out.write("            <div class=\"nav-links\">\n");
      out.write("                <a href=\"index.jsp\" class=\"active\"><i class=\"fas fa-home\"></i> Home</a>\n");
      out.write("                <a href=\"gallery.jsp\"><i class=\"fas fa-images\"></i> Gallery</a>\n");
      out.write("                ");
 if (session.getAttribute("user_id") != null) { 
      out.write("\n");
      out.write("                    <a href=\"dashboard_visitor.jsp\"><i class=\"fas fa-user\"></i> Dashboard Saya</a>\n");
      out.write("                    <a href=\"");
      out.print( session.getAttribute("role").equals("admin") ? "admin_dashboard.jsp" : "seniman_dashboard.jsp" );
      out.write("\">\n");
      out.write("                        <i class=\"fas fa-tachometer-alt\"></i> Dashboard\n");
      out.write("                    </a>\n");
      out.write("                    <a href=\"logout.jsp\"><i class=\"fas fa-sign-out-alt\"></i> Logout</a>\n");
      out.write("                ");
 } else { 
      out.write("\n");
      out.write("                    <a href=\"login.jsp\"><i class=\"fas fa-sign-in-alt\"></i> Login</a>\n");
      out.write("                ");
 } 
      out.write("\n");
      out.write("            </div>\n");
      out.write("        </nav>\n");
      out.write("\n");
      out.write("        <section class=\"hero\">\n");
      out.write("            <h2 style=\"font-size: 48px; margin-bottom: 20px;\">Selamat Datang di Galeri Seni</h2>\n");
      out.write("            <p style=\"font-size: 18px; max-width: 600px; margin: 0 auto 30px;\">\n");
      out.write("                Temukan karya seni terbaik dari seniman berbakat. Koleksi lukisan, patung, fotografi, dan digital art.\n");
      out.write("            </p>\n");
      out.write("            <div style=\"display: flex; gap: 15px; justify-content: center;\">\n");
      out.write("                <a href=\"#karya-terbaru\" class=\"btn btn-primary\" style=\"background: white; color: #9c88ff;\">\n");
      out.write("                    <i class=\"fas fa-paint-brush\"></i> Lihat Karya\n");
      out.write("                </a>\n");
      out.write("                ");
 if (session.getAttribute("user_id") == null) { 
      out.write("\n");
      out.write("                <a href=\"login.jsp\" class=\"btn btn-secondary\" style=\"background: rgba(255,255,255,0.2); border: 2px solid white;\">\n");
      out.write("                    <i class=\"fas fa-user-plus\"></i> Daftar/Masuk\n");
      out.write("                </a>\n");
      out.write("                ");
 } 
      out.write("\n");
      out.write("            </div>\n");
      out.write("        </section>\n");
      out.write('\n');

    if (session.getAttribute("user_id") != null) {
        String user_id = session.getAttribute("user_id").toString();
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
            
            // Hitung statistik
            String countSql = "SELECT " +
                             "SUM(CASE WHEN status_pembayaran = 'lunas' THEN 1 ELSE 0 END) as lunas, " +
                             "SUM(CASE WHEN status_pembayaran = 'pending' THEN 1 ELSE 0 END) as pending, " +
                             "SUM(CASE WHEN status_pembayaran = 'ditolak' THEN 1 ELSE 0 END) as ditolak " +
                             "FROM transaksi WHERE pembeli_id = ?";
            
            pstmt = con.prepareStatement(countSql);
            pstmt.setInt(1, Integer.parseInt(user_id));
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                int lunas = rs.getInt("lunas");
                int pending = rs.getInt("pending");
                int ditolak = rs.getInt("ditolak");
                
                if (lunas + pending + ditolak > 0) {

      out.write("\n");
      out.write("<div class=\"card\" style=\"margin-top: 30px; background: linear-gradient(135deg, #9c88ff 0%, #8c7ae6 100%); color: white;\">\n");
      out.write("    <h3 style=\"color: white;\"><i class=\"fas fa-history\"></i> Riwayat Transaksi Anda</h3>\n");
      out.write("    <div style=\"display: flex; justify-content: space-around; text-align: center; margin: 20px 0;\">\n");
      out.write("        <div>\n");
      out.write("            <h2 style=\"font-size: 36px; margin: 0;\">");
      out.print( lunas );
      out.write("</h2>\n");
      out.write("            <p>Lunas</p>\n");
      out.write("        </div>\n");
      out.write("        <div>\n");
      out.write("            <h2 style=\"font-size: 36px; margin: 0;\">");
      out.print( pending );
      out.write("</h2>\n");
      out.write("            <p>Pending</p>\n");
      out.write("        </div>\n");
      out.write("        <div>\n");
      out.write("            <h2 style=\"font-size: 36px; margin: 0;\">");
      out.print( ditolak );
      out.write("</h2>\n");
      out.write("            <p>Ditolak</p>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("    <div style=\"text-align: center;\">\n");
      out.write("        <a href=\"visitor_dashboard.jsp\" class=\"btn-buy\" style=\"background: white; color: #9c88ff;\">\n");
      out.write("            <i class=\"fas fa-external-link-alt\"></i> Buka Dashboard Transaksi\n");
      out.write("        </a>\n");
      out.write("    </div>\n");
      out.write("</div>\n");

                }
            }
        } catch(Exception e) {
            // Silent error
        } finally {
            if (rs != null) try { rs.close(); } catch(Exception e) {}
            if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
            if (con != null) try { con.close(); } catch(Exception e) {}
        }
    }

      out.write("\n");
      out.write("        <div class=\"features\">\n");
      out.write("            <div class=\"feature-card\">\n");
      out.write("                <div class=\"feature-icon\">\n");
      out.write("                    <i class=\"fas fa-paint-brush\"></i>\n");
      out.write("                </div>\n");
      out.write("                <h3>Koleksi Terbaik</h3>\n");
      out.write("                <p>Karya seni pilihan dari seniman terbaik dengan kualitas premium</p>\n");
      out.write("            </div>\n");
      out.write("            \n");
      out.write("            <div class=\"feature-card\">\n");
      out.write("                <div class=\"feature-icon\">\n");
      out.write("                    <i class=\"fas fa-shield-alt\"></i>\n");
      out.write("                </div>\n");
      out.write("                <h3>Terjamin Keaslian</h3>\n");
      out.write("                <p>Setiap karya melalui proses verifikasi dan sertifikasi keaslian</p>\n");
      out.write("            </div>\n");
      out.write("            \n");
      out.write("            <div class=\"feature-card\">\n");
      out.write("                <div class=\"feature-icon\">\n");
      out.write("                    <i class=\"fas fa-shipping-fast\"></i>\n");
      out.write("                </div>\n");
      out.write("                <h3>Pengiriman Aman</h3>\n");
      out.write("                <p>Pengemasan khusus dan pengiriman terjamin sampai tujuan</p>\n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        ");
      out.write("\n");
      out.write("        <div class=\"card\" id=\"karya-terbaru\">\n");
      out.write("            <div style=\"display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;\">\n");
      out.write("                <h3><i class=\"fas fa-star\"></i> Karya Terbaru</h3>\n");
      out.write("                <a href=\"gallery.jsp\" class=\"btn btn-secondary\">Lihat Semua <i class=\"fas fa-arrow-right\"></i></a>\n");
      out.write("            </div>\n");
      out.write("            \n");
      out.write("            ");

                // Koneksi database
                Connection con = null;
                Statement stmt = null;
                ResultSet rs = null;
                
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
                    stmt = con.createStatement();
                    
                    // ========== MODIFIKASI DI SINI ==========
                    // Ambil 6 karya terbaru yang sudah disetujui DAN tidak dihapus
                    String sql = "SELECT k.*, u.nama_lengkap as seniman FROM karya_seni k " +
                               "JOIN users u ON k.seniman_id = u.id " +
                               "WHERE k.status='disetujui' AND k.deleted = 0 " +  // TAMBAH "AND k.deleted = 0"
                               "ORDER BY k.tanggal_upload DESC LIMIT 6";
                    // ========== END MODIFIKASI ==========
                    
                    rs = stmt.executeQuery(sql);
                    
                    if (!rs.isBeforeFirst()) {
            
      out.write("\n");
      out.write("            <div style=\"text-align: center; padding: 40px; color: #5d4a9c;\">\n");
      out.write("                <i class=\"fas fa-paint-brush\" style=\"font-size: 48px; opacity: 0.5;\"></i>\n");
      out.write("                <h3>Belum ada karya seni</h3>\n");
      out.write("                <p>Seniman sedang mempersiapkan karya terbaik mereka</p>\n");
      out.write("            </div>\n");
      out.write("            ");

                    } else {
            
      out.write("\n");
      out.write("            <div class=\"gallery\">\n");
      out.write("                ");
 while (rs.next()) { 
                    String gambar = rs.getString("gambar");
                    String judul = rs.getString("judul");
                    String deskripsi = rs.getString("deskripsi");
                    if (deskripsi.length() > 100) {
                        deskripsi = deskripsi.substring(0, 100) + "...";
                    }
                
      out.write("\n");
      out.write("                <div class=\"artwork-card\">\n");
      out.write("                    <div style=\"position: relative;\">\n");
      out.write("                        <img src=\"");
      out.print( gambar );
      out.write("\" \n");
      out.write("                             alt=\"");
      out.print( judul );
      out.write("\" \n");
      out.write("                             class=\"artwork-img\"\n");
      out.write("                             onerror=\"this.onerror=null; this.src='https://via.placeholder.com/400x300/9c88ff/ffffff?text=");
      out.print( java.net.URLEncoder.encode(judul, "UTF-8") );
      out.write("'\">\n");
      out.write("                        ");
 if (rs.getString("status").equals("terjual")) { 
      out.write("\n");
      out.write("                        <div style=\"position: absolute; top: 10px; right: 10px; background: #fd79a8; color: white; padding: 5px 10px; border-radius: 5px; font-size: 12px;\">\n");
      out.write("                            <i class=\"fas fa-tag\"></i> TERJUAL\n");
      out.write("                        </div>\n");
      out.write("                        ");
 } 
      out.write("\n");
      out.write("                    </div>\n");
      out.write("                    <div class=\"artwork-info\">\n");
      out.write("                        <h4>");
      out.print( judul );
      out.write("</h4>\n");
      out.write("                        <p style=\"color: #666; font-size: 14px; margin: 5px 0;\">\n");
      out.write("                            <i class=\"fas fa-user\"></i> ");
      out.print( rs.getString("seniman") );
      out.write("\n");
      out.write("                        </p>\n");
      out.write("                        <p style=\"color: #666; font-size: 14px; margin: 5px 0;\">\n");
      out.write("                            <i class=\"fas fa-tag\"></i> ");
      out.print( rs.getString("kategori") );
      out.write("\n");
      out.write("                        </p>\n");
      out.write("                        <p style=\"margin: 10px 0;\">");
      out.print( deskripsi );
      out.write("</p>\n");
      out.write("                        \n");
      out.write("                        <div style=\"display: flex; justify-content: space-between; align-items: center; margin-top: 15px;\">\n");
      out.write("                            <span class=\"artwork-price\">Rp ");
      out.print( String.format("%,.0f", rs.getDouble("harga")) );
      out.write("</span>\n");
      out.write("                            <span class=\"status status-");
      out.print( rs.getString("status") );
      out.write("\">\n");
      out.write("                                ");
      out.print( rs.getString("status").equals("terjual") ? "Terjual" : "Tersedia" );
      out.write("\n");
      out.write("                            </span>\n");
      out.write("                        </div>\n");
      out.write("                        \n");
      out.write("                        ");
      out.write("\n");
      out.write("                        <div style=\"margin-top: 15px;\">\n");
      out.write("                            ");
 if (session.getAttribute("user_id") != null) { 
                                if (rs.getString("status").equals("disetujui")) {
                            
      out.write("\n");
      out.write("                            <div style=\"display: flex; gap: 10px;\">\n");
      out.write("                                <a href=\"transaksi.jsp?karya_id=");
      out.print( rs.getInt("id") );
      out.write("\" \n");
      out.write("                                   class=\"btn btn-primary\" style=\"flex: 1; text-align: center;\">\n");
      out.write("                                   <i class=\"fas fa-shopping-cart\"></i> Beli Sekarang\n");
      out.write("                                </a>\n");
      out.write("                                <a href=\"detail_karya.jsp?id=");
      out.print( rs.getInt("id") );
      out.write("\" \n");
      out.write("                                   class=\"btn btn-secondary\">\n");
      out.write("                                   <i class=\"fas fa-eye\"></i>\n");
      out.write("                                </a>\n");
      out.write("                            </div>\n");
      out.write("                            ");
 } else if (rs.getString("status").equals("terjual")) { 
      out.write("\n");
      out.write("                            <button class=\"btn btn-secondary\" style=\"width: 100%;\" disabled>\n");
      out.write("                                <i class=\"fas fa-times-circle\"></i> Sudah Terjual\n");
      out.write("                            </button>\n");
      out.write("                            ");
 }
                            } else { 
      out.write("\n");
      out.write("                            <a href=\"login.jsp\" class=\"btn btn-primary\" style=\"width: 100%;\">\n");
      out.write("                                <i class=\"fas fa-sign-in-alt\"></i> Login untuk Membeli\n");
      out.write("                            </a>\n");
      out.write("                            ");
 } 
      out.write("\n");
      out.write("                        </div>\n");
      out.write("                    </div>\n");
      out.write("                </div>\n");
      out.write("                ");
 } 
      out.write("\n");
      out.write("            </div>\n");
      out.write("            ");

                    }
                    
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                } finally {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (con != null) con.close();
                }
            
      out.write("\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        ");
      out.write("\n");
      out.write("        <div class=\"card\">\n");
      out.write("            <h3><i class=\"fas fa-info-circle\"></i> Cara Membeli Karya Seni</h3>\n");
      out.write("            <div style=\"display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-top: 20px;\">\n");
      out.write("                <div style=\"text-align: center;\">\n");
      out.write("                    <div style=\"background: #9c88ff; color: white; width: 50px; height: 50px; line-height: 50px; border-radius: 50%; margin: 0 auto 15px; font-weight: bold;\">1</div>\n");
      out.write("                    <h4>Login/Register</h4>\n");
      out.write("                    <p>Buat akun atau login untuk mulai berbelanja</p>\n");
      out.write("                </div>\n");
      out.write("                <div style=\"text-align: center;\">\n");
      out.write("                    <div style=\"background: #9c88ff; color: white; width: 50px; height: 50px; line-height: 50px; border-radius: 50%; margin: 0 auto 15px; font-weight: bold;\">2</div>\n");
      out.write("                    <h4>Pilih Karya</h4>\n");
      out.write("                    <p>Telusuri galeri dan pilih karya favorit Anda</p>\n");
      out.write("                </div>\n");
      out.write("                <div style=\"text-align: center;\">\n");
      out.write("                    <div style=\"background: #9c88ff; color: white; width: 50px; height: 50px; line-height: 50px; border-radius: 50%; margin: 0 auto 15px; font-weight: bold;\">3</div>\n");
      out.write("                    <h4>Checkout</h4>\n");
      out.write("                    <p>Lakukan pembayaran dengan metode pilihan</p>\n");
      out.write("                </div>\n");
      out.write("                <div style=\"text-align: center;\">\n");
      out.write("                    <div style=\"background: #9c88ff; color: white; width: 50px; height: 50px; line-height: 50px; border-radius: 50%; margin: 0 auto 15px; font-weight: bold;\">4</div>\n");
      out.write("                    <h4>Terima Karya</h4>\n");
      out.write("                    <p>Karya akan dikirim setelah pembayaran dikonfirmasi</p>\n");
      out.write("                </div>\n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("\n");
      out.write("        ");
      out.write("\n");
      out.write("        <div class=\"card\" style=\"background: linear-gradient(135deg, #8c7ae6, #a29bfe); color: white; text-align: center;\">\n");
      out.write("            <h2 style=\"margin-bottom: 20px;\">Siap Memulai Koleksi Seni Anda?</h2>\n");
      out.write("            <p style=\"margin-bottom: 30px; font-size: 18px;\">Bergabunglah dengan komunitas pecinta seni dan mulai koleksi karya terbaik</p>\n");
      out.write("            <div style=\"display: flex; gap: 15px; justify-content: center;\">\n");
      out.write("                ");
 if (session.getAttribute("user_id") == null) { 
      out.write("\n");
      out.write("                <a href=\"register.jsp\" class=\"btn btn-primary\" style=\"background: white; color: #8c7ae6;\">\n");
      out.write("                    <i class=\"fas fa-user-plus\"></i> Daftar Sekarang\n");
      out.write("                </a>\n");
      out.write("                <a href=\"login.jsp\" class=\"btn btn-secondary\" style=\"background: rgba(255,255,255,0.2); border: 2px solid white;\">\n");
      out.write("                    <i class=\"fas fa-sign-in-alt\"></i> Login\n");
      out.write("                </a>\n");
      out.write("                ");
 } else { 
      out.write("\n");
      out.write("                <a href=\"gallery.jsp\" class=\"btn btn-primary\" style=\"background: white; color: #8c7ae6;\">\n");
      out.write("                    <i class=\"fas fa-shopping-cart\"></i> Lihat Galeri\n");
      out.write("                </a>\n");
      out.write("                <a href=\"");
      out.print( session.getAttribute("role").equals("seniman") ? "upload_karya.jsp" : "admin_dashboard.jsp" );
      out.write("\" \n");
      out.write("                   class=\"btn btn-secondary\" style=\"background: rgba(255,255,255,0.2); border: 2px solid white;\">\n");
      out.write("                    <i class=\"fas fa-plus-circle\"></i> Tambah Karya\n");
      out.write("                </a>\n");
      out.write("                ");
 } 
      out.write("\n");
      out.write("            </div>\n");
      out.write("        </div>\n");
      out.write("    </div>\n");
      out.write("\n");
      out.write("    <script>\n");
      out.write("        // Animasi untuk cards\n");
      out.write("        document.addEventListener('DOMContentLoaded', function() {\n");
      out.write("            const cards = document.querySelectorAll('.artwork-card, .feature-card');\n");
      out.write("            cards.forEach((card, index) => {\n");
      out.write("                card.style.animationDelay = (index * 0.1) + 's';\n");
      out.write("            });\n");
      out.write("            \n");
      out.write("            // Smooth scroll untuk link anchor\n");
      out.write("            document.querySelectorAll('a[href^=\"#\"]').forEach(anchor => {\n");
      out.write("                anchor.addEventListener('click', function(e) {\n");
      out.write("                    e.preventDefault();\n");
      out.write("                    const target = document.querySelector(this.getAttribute('href'));\n");
      out.write("                    if (target) {\n");
      out.write("                        target.scrollIntoView({ behavior: 'smooth' });\n");
      out.write("                    }\n");
      out.write("                });\n");
      out.write("            });\n");
      out.write("        });\n");
      out.write("    </script>\n");
      out.write("</body>\n");
      out.write("</html>");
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
