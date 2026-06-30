<%@page import="java.sql.*"%>
<%
    String id = request.getParameter("id");
    if (id == null) {
        response.sendRedirect("gallery.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Detail Karya - Galeri Seni</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Detail Karya Seni</h1>
            </div>
            <div class="nav-links">
    <a href="index.jsp"><i class="fas fa-home"></i> Home</a> <!-- TAMBAH INI -->
    <a href="gallery.jsp"><i class="fas fa-arrow-left"></i> Kembali ke Galeri</a>
    <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>
        </nav>

        <%
            // Deklarasi variabel di sini
            Connection con = null;
            PreparedStatement pstmt = null;
            ResultSet rs = null; // HAPUS DEKLARASI rs DI BAWAH LAGI
            
            try {
                Class.forName("com.mysql.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
                
                // Ambil data karya
                String sql = "SELECT k.*, u.nama_lengkap as seniman, u.email FROM karya_seni k " +
                           "JOIN users u ON k.seniman_id = u.id WHERE k.id = ?";
                pstmt = con.prepareStatement(sql);
                pstmt.setInt(1, Integer.parseInt(id));
                rs = pstmt.executeQuery(); // INI SUDAH DIDEKLARASIKAN DI ATAS
                
                if (!rs.next()) {
        %>
        <div class="alert alert-danger">
            <i class="fas fa-exclamation-circle"></i> Karya tidak ditemukan.
        </div>
        <%
                    return;
                }
                
                // Ambil data
                String judul = rs.getString("judul");
                String deskripsi = rs.getString("deskripsi");
                String kategori = rs.getString("kategori");
                double harga = rs.getDouble("harga");
                String gambar = rs.getString("gambar");
                String status = rs.getString("status");
                String seniman = rs.getString("seniman");
                String email = rs.getString("email");
                Timestamp tanggal = rs.getTimestamp("tanggal_upload");
                
                // Ambil karya lain dari seniman yang sama
                PreparedStatement pstmt2 = null;
                ResultSet rsLain = null; // NAMA BERBEDA, JANGAN PAKAI rs LAGI
                try {
                    String sqlLain = "SELECT k.* FROM karya_seni k " +
                                   "WHERE k.seniman_id = ? AND k.id != ? AND k.status='disetujui' LIMIT 4";
                    pstmt2 = con.prepareStatement(sqlLain);
                    pstmt2.setInt(1, rs.getInt("seniman_id"));
                    pstmt2.setInt(2, Integer.parseInt(id));
                    rsLain = pstmt2.executeQuery();
        %>
        
        <div class="card">
            <div style="display: flex; gap: 40px; flex-wrap: wrap;">
                <div style="flex: 1; min-width: 300px;">
                    <img src="<%= gambar %>" 
                         alt="<%= judul %>" 
                         style="width: 100%; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.1);"
                         onerror="this.src='https://via.placeholder.com/400x300/9c88ff/ffffff?text=<%= java.net.URLEncoder.encode(judul, "UTF-8") %>'">
                </div>
                <div style="flex: 2; min-width: 300px;">
                    <h1 style="color: #5d4a9c; margin-bottom: 20px;"><%= judul %></h1>
                    
                    <div style="background-color: rgba(156, 136, 255, 0.1); padding: 20px; border-radius: 15px; margin-bottom: 20px;">
                        <div style="display: flex; justify-content: space-between; align-items: center;">
                            <div>
                                <h2 style="color: #9c88ff; margin: 0;">Rp <%= String.format("%,.0f", harga) %></h2>
                                <span class="status status-<%= status %>" style="margin-top: 10px; display: inline-block;">
                                    <%= status %>
                                </span>
                            </div>
                            
                            <% if (status.equals("disetujui") && session.getAttribute("user_id") != null) { %>
                            <a href="transaksi.jsp?karya_id=<%= id %>" class="btn btn-primary">
                                <i class="fas fa-shopping-cart"></i> Beli Sekarang
                            </a>
                            <% } %>
                        </div>
                    </div>
                    
                    <div style="margin-bottom: 20px;">
                        <h3 style="color: #5d4a9c; margin-bottom: 10px;">Informasi Karya</h3>
                        <div style="display: grid; grid-template-columns: repeat(auto-fill, minmax(200px, 1fr)); gap: 15px;">
                            <div>
                                <strong><i class="fas fa-user"></i> Seniman</strong>
                                <p><%= seniman %></p>
                            </div>
                            <div>
                                <strong><i class="fas fa-tag"></i> Kategori</strong>
                                <p><%= kategori %></p>
                            </div>
                            <div>
                                <strong><i class="fas fa-calendar"></i> Tanggal Upload</strong>
                                <p><%= tanggal %></p>
                            </div>
                            <div>
                                <strong><i class="fas fa-envelope"></i> Kontak Seniman</strong>
                                <p><%= email %></p>
                            </div>
                        </div>
                    </div>
                    
                    <div>
                        <h3 style="color: #5d4a9c; margin-bottom: 10px;">Deskripsi</h3>
                        <p style="line-height: 1.6;"><%= deskripsi %></p>
                    </div>
                </div>
            </div>
        </div>
        
        <%-- Karya lain dari seniman yang sama --%>
        <% if (rsLain.isBeforeFirst()) { %>
        <div class="card">
            <h3><i class="fas fa-paint-brush"></i> Karya Lain dari <%= seniman %></h3>
            <div class="gallery">
                <% while (rsLain.next()) { %>
                <div class="artwork-card">
                    <img src="<%= rsLain.getString("gambar") %>" 
                         alt="<%= rsLain.getString("judul") %>" 
                         class="artwork-img"
                         onerror="this.src='https://via.placeholder.com/300x200/9c88ff/ffffff?text=<%= java.net.URLEncoder.encode(rsLain.getString("judul"), "UTF-8") %>'">
                    <div class="artwork-info">
                        <h4><%= rsLain.getString("judul") %></h4>
                        <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 15px;">
                            <span class="artwork-price">Rp <%= String.format("%,.0f", rsLain.getDouble("harga")) %></span>
                            <span class="status status-disetujui">Tersedia</span>
                        </div>
                        <div style="margin-top: 15px;">
                            <a href="detail_karya.jsp?id=<%= rsLain.getInt("id") %>" class="btn btn-secondary" style="width: 100%;">
                                <i class="fas fa-eye"></i> Lihat Detail
                            </a>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
        </div>
        <% } 
                
                } finally {
                    if (rsLain != null) rsLain.close();
                    if (pstmt2 != null) pstmt2.close();
                }
                
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                e.printStackTrace();
            } finally {
                // Tutup koneksi
                if (rs != null) rs.close();
                if (pstmt != null) pstmt.close();
                if (con != null) con.close();
            }
        %>
    </div>
    
    <script>
        // Animasi untuk cards
        document.addEventListener('DOMContentLoaded', function() {
            const karyaCards = document.querySelectorAll('.artwork-card');
            karyaCards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
        });
    </script>
</body>
</html>