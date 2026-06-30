<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Galeri Seni Modern - Home</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .hero {
            background: linear-gradient(135deg, #9c88ff, #e1b0ff);
            color: white;
            padding: 80px 20px;
            text-align: center;
            border-radius: 20px;
            margin-bottom: 40px;
        }
        .features {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
            margin: 40px 0;
        }
        .feature-card {
            background: white;
            padding: 30px;
            border-radius: 15px;
            text-align: center;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
            transition: transform 0.3s;
        }
        .feature-card:hover {
            transform: translateY(-10px);
        }
        .feature-icon {
            font-size: 48px;
            color: #9c88ff;
            margin-bottom: 20px;
        }
    </style>
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Galeri Seni Modern</h1>
            </div>
            <div class="nav-links">
                <a href="index.jsp" class="active"><i class="fas fa-home"></i> Home</a>
                <a href="gallery.jsp"><i class="fas fa-images"></i> Gallery</a>
                <% if (session.getAttribute("user_id") != null) { %>
                    <a href="dashboard_visitor.jsp"><i class="fas fa-user"></i> Dashboard Saya</a>
                    <a href="<%= session.getAttribute("role").equals("admin") ? "admin_dashboard.jsp" : "seniman_dashboard.jsp" %>">
                        <i class="fas fa-tachometer-alt"></i> Dashboard
                    </a>
                    <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
                <% } else { %>
                    <a href="login.jsp"><i class="fas fa-sign-in-alt"></i> Login</a>
                <% } %>
            </div>
        </nav>

        <section class="hero">
            <h2 style="font-size: 48px; margin-bottom: 20px;">Selamat Datang di Galeri Seni</h2>
            <p style="font-size: 18px; max-width: 600px; margin: 0 auto 30px;">
                Temukan karya seni terbaik dari seniman berbakat. Koleksi lukisan, patung, fotografi, dan digital art.
            </p>
            <div style="display: flex; gap: 15px; justify-content: center;">
                <a href="#karya-terbaru" class="btn btn-primary" style="background: white; color: #9c88ff;">
                    <i class="fas fa-paint-brush"></i> Lihat Karya
                </a>
                <% if (session.getAttribute("user_id") == null) { %>
                <a href="login.jsp" class="btn btn-secondary" style="background: rgba(255,255,255,0.2); border: 2px solid white;">
                    <i class="fas fa-user-plus"></i> Daftar/Masuk
                </a>
                <% } %>
            </div>
        </section>
<%-- RIWAYAT TRANSAKSI SINGKAT --%>
<%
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
%>
<div class="card" style="margin-top: 30px; background: linear-gradient(135deg, #9c88ff 0%, #8c7ae6 100%); color: white;">
    <h3 style="color: white;"><i class="fas fa-history"></i> Riwayat Transaksi Anda</h3>
    <div style="display: flex; justify-content: space-around; text-align: center; margin: 20px 0;">
        <div>
            <h2 style="font-size: 36px; margin: 0;"><%= lunas %></h2>
            <p>Lunas</p>
        </div>
        <div>
            <h2 style="font-size: 36px; margin: 0;"><%= pending %></h2>
            <p>Pending</p>
        </div>
        <div>
            <h2 style="font-size: 36px; margin: 0;"><%= ditolak %></h2>
            <p>Ditolak</p>
        </div>
    </div>
    <div style="text-align: center;">
        <a href="visitor_dashboard.jsp" class="btn-buy" style="background: white; color: #9c88ff;">
            <i class="fas fa-external-link-alt"></i> Buka Dashboard Transaksi
        </a>
    </div>
</div>
<%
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
%>
        <div class="features">
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-paint-brush"></i>
                </div>
                <h3>Koleksi Terbaik</h3>
                <p>Karya seni pilihan dari seniman terbaik dengan kualitas premium</p>
            </div>
            
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-shield-alt"></i>
                </div>
                <h3>Terjamin Keaslian</h3>
                <p>Setiap karya melalui proses verifikasi dan sertifikasi keaslian</p>
            </div>
            
            <div class="feature-card">
                <div class="feature-icon">
                    <i class="fas fa-shipping-fast"></i>
                </div>
                <h3>Pengiriman Aman</h3>
                <p>Pengemasan khusus dan pengiriman terjamin sampai tujuan</p>
            </div>
        </div>

        <%-- Karya Seni Terbaru yang Sudah Disetujui --%>
        <div class="card" id="karya-terbaru">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 30px;">
                <h3><i class="fas fa-star"></i> Karya Terbaru</h3>
                <a href="gallery.jsp" class="btn btn-secondary">Lihat Semua <i class="fas fa-arrow-right"></i></a>
            </div>
            
            <%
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
            %>
            <div style="text-align: center; padding: 40px; color: #5d4a9c;">
                <i class="fas fa-paint-brush" style="font-size: 48px; opacity: 0.5;"></i>
                <h3>Belum ada karya seni</h3>
                <p>Seniman sedang mempersiapkan karya terbaik mereka</p>
            </div>
            <%
                    } else {
            %>
            <div class="gallery">
                <% while (rs.next()) { 
                    String gambar = rs.getString("gambar");
                    String judul = rs.getString("judul");
                    String deskripsi = rs.getString("deskripsi");
                    if (deskripsi.length() > 100) {
                        deskripsi = deskripsi.substring(0, 100) + "...";
                    }
                %>
                <div class="artwork-card">
                    <div style="position: relative;">
                        <img src="<%= gambar %>" 
                             alt="<%= judul %>" 
                             class="artwork-img"
                             onerror="this.onerror=null; this.src='https://via.placeholder.com/400x300/9c88ff/ffffff?text=<%= java.net.URLEncoder.encode(judul, "UTF-8") %>'">
                        <% if (rs.getString("status").equals("terjual")) { %>
                        <div style="position: absolute; top: 10px; right: 10px; background: #fd79a8; color: white; padding: 5px 10px; border-radius: 5px; font-size: 12px;">
                            <i class="fas fa-tag"></i> TERJUAL
                        </div>
                        <% } %>
                    </div>
                    <div class="artwork-info">
                        <h4><%= judul %></h4>
                        <p style="color: #666; font-size: 14px; margin: 5px 0;">
                            <i class="fas fa-user"></i> <%= rs.getString("seniman") %>
                        </p>
                        <p style="color: #666; font-size: 14px; margin: 5px 0;">
                            <i class="fas fa-tag"></i> <%= rs.getString("kategori") %>
                        </p>
                        <p style="margin: 10px 0;"><%= deskripsi %></p>
                        
                        <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 15px;">
                            <span class="artwork-price">Rp <%= String.format("%,.0f", rs.getDouble("harga")) %></span>
                            <span class="status status-<%= rs.getString("status") %>">
                                <%= rs.getString("status").equals("terjual") ? "Terjual" : "Tersedia" %>
                            </span>
                        </div>
                        
                        <%-- TOMBOL PEMBELIAN --%>
                        <div style="margin-top: 15px;">
                            <% if (session.getAttribute("user_id") != null) { 
                                if (rs.getString("status").equals("disetujui")) {
                            %>
                            <div style="display: flex; gap: 10px;">
                                <a href="transaksi.jsp?karya_id=<%= rs.getInt("id") %>" 
                                   class="btn btn-primary" style="flex: 1; text-align: center;">
                                   <i class="fas fa-shopping-cart"></i> Beli Sekarang
                                </a>
                                <a href="detail_karya.jsp?id=<%= rs.getInt("id") %>" 
                                   class="btn btn-secondary">
                                   <i class="fas fa-eye"></i>
                                </a>
                            </div>
                            <% } else if (rs.getString("status").equals("terjual")) { %>
                            <button class="btn btn-secondary" style="width: 100%;" disabled>
                                <i class="fas fa-times-circle"></i> Sudah Terjual
                            </button>
                            <% }
                            } else { %>
                            <a href="login.jsp" class="btn btn-primary" style="width: 100%;">
                                <i class="fas fa-sign-in-alt"></i> Login untuk Membeli
                            </a>
                            <% } %>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
            <%
                    }
                    
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                } finally {
                    if (rs != null) rs.close();
                    if (stmt != null) stmt.close();
                    if (con != null) con.close();
                }
            %>
        </div>

        <%-- Info Untuk Pengunjung --%>
        <div class="card">
            <h3><i class="fas fa-info-circle"></i> Cara Membeli Karya Seni</h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 20px; margin-top: 20px;">
                <div style="text-align: center;">
                    <div style="background: #9c88ff; color: white; width: 50px; height: 50px; line-height: 50px; border-radius: 50%; margin: 0 auto 15px; font-weight: bold;">1</div>
                    <h4>Login/Register</h4>
                    <p>Buat akun atau login untuk mulai berbelanja</p>
                </div>
                <div style="text-align: center;">
                    <div style="background: #9c88ff; color: white; width: 50px; height: 50px; line-height: 50px; border-radius: 50%; margin: 0 auto 15px; font-weight: bold;">2</div>
                    <h4>Pilih Karya</h4>
                    <p>Telusuri galeri dan pilih karya favorit Anda</p>
                </div>
                <div style="text-align: center;">
                    <div style="background: #9c88ff; color: white; width: 50px; height: 50px; line-height: 50px; border-radius: 50%; margin: 0 auto 15px; font-weight: bold;">3</div>
                    <h4>Checkout</h4>
                    <p>Lakukan pembayaran dengan metode pilihan</p>
                </div>
                <div style="text-align: center;">
                    <div style="background: #9c88ff; color: white; width: 50px; height: 50px; line-height: 50px; border-radius: 50%; margin: 0 auto 15px; font-weight: bold;">4</div>
                    <h4>Terima Karya</h4>
                    <p>Karya akan dikirim setelah pembayaran dikonfirmasi</p>
                </div>
            </div>
        </div>

        <%-- Call to Action --%>
        <div class="card" style="background: linear-gradient(135deg, #8c7ae6, #a29bfe); color: white; text-align: center;">
            <h2 style="margin-bottom: 20px;">Siap Memulai Koleksi Seni Anda?</h2>
            <p style="margin-bottom: 30px; font-size: 18px;">Bergabunglah dengan komunitas pecinta seni dan mulai koleksi karya terbaik</p>
            <div style="display: flex; gap: 15px; justify-content: center;">
                <% if (session.getAttribute("user_id") == null) { %>
                <a href="register.jsp" class="btn btn-primary" style="background: white; color: #8c7ae6;">
                    <i class="fas fa-user-plus"></i> Daftar Sekarang
                </a>
                <a href="login.jsp" class="btn btn-secondary" style="background: rgba(255,255,255,0.2); border: 2px solid white;">
                    <i class="fas fa-sign-in-alt"></i> Login
                </a>
                <% } else { %>
                <a href="gallery.jsp" class="btn btn-primary" style="background: white; color: #8c7ae6;">
                    <i class="fas fa-shopping-cart"></i> Lihat Galeri
                </a>
                <a href="<%= session.getAttribute("role").equals("seniman") ? "upload_karya.jsp" : "admin_dashboard.jsp" %>" 
                   class="btn btn-secondary" style="background: rgba(255,255,255,0.2); border: 2px solid white;">
                    <i class="fas fa-plus-circle"></i> Tambah Karya
                </a>
                <% } %>
            </div>
        </div>
    </div>

    <script>
        // Animasi untuk cards
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.artwork-card, .feature-card');
            cards.forEach((card, index) => {
                card.style.animationDelay = (index * 0.1) + 's';
            });
            
            // Smooth scroll untuk link anchor
            document.querySelectorAll('a[href^="#"]').forEach(anchor => {
                anchor.addEventListener('click', function(e) {
                    e.preventDefault();
                    const target = document.querySelector(this.getAttribute('href'));
                    if (target) {
                        target.scrollIntoView({ behavior: 'smooth' });
                    }
                });
            });
        });
    </script>
</body>
</html>