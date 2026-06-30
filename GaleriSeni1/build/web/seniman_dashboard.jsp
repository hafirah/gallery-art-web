<%@page import="java.sql.*"%>
<%@page import="java.io.*"%>
<%
    // Cek session login
    if (session.getAttribute("role") == null || !session.getAttribute("role").equals("seniman")) {
        response.sendRedirect("login.jsp?role=seniman");
        return;
    }
    
    int senimanId = (Integer) session.getAttribute("user_id");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard Seniman - Galeri Seni</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Dashboard Seniman</h1>
            </div>
            <div class="nav-links">
                <div class="nav-links">
                    <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
                    <a href="seniman_dashboard.jsp" class="active"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                    <a href="upload_karya.jsp"><i class="fas fa-upload"></i> Upload Karya</a>
                    <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
                </div>
                <span style="color: #5d4a9c; margin-right: 15px;">
                    <i class="fas fa-user"></i> <%= session.getAttribute("nama_lengkap") %>
                </span>
            </div>
        </nav>

        <%-- Pesan sukses --%>
        <% 
            String success = request.getParameter("success");
            if (success != null) { 
        %>
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> 
            <% 
                if (success.equals("upload")) {
                    out.print("Karya berhasil diupload! Menunggu persetujuan admin.");
                } else if (success.equals("update")) {
                    out.print("Karya berhasil diperbarui!");
                } else if (success.equals("deleted")) {
                    out.print("Karya berhasil dihapus!");
                }
            %>
        </div>
        <% } %>

        <% 
            // BUAT KONEKSI DI SINI
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            
            try {
                Class.forName("com.mysql.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
                stmt = con.createStatement();
        %>
        
        <%-- Statistik Seniman --%>
        <div class="card">
            <h3><i class="fas fa-chart-bar"></i> Statistik Karyaku</h3>
            <div class="gallery">
                <div class="artwork-card" style="text-align: center;">
                    <%
                        String sql1 = "SELECT COUNT(*) as total FROM karya_seni WHERE seniman_id=" + senimanId;
                        rs = stmt.executeQuery(sql1);
                        if (rs.next()) {
                    %>
                    <h1 style="color: #9c88ff; font-size: 48px;"><%= rs.getInt("total") %></h1>
                    <% } 
                        rs.close();
                    %>
                    <p>Total Karya</p>
                </div>
                
                <div class="artwork-card" style="text-align: center;">
                    <%
                        String sql2 = "SELECT COUNT(*) as total FROM karya_seni WHERE seniman_id=" + senimanId + " AND status='disetujui'";
                        rs = stmt.executeQuery(sql2);
                        if (rs.next()) {
                    %>
                    <h1 style="color: #78e08f; font-size: 48px;"><%= rs.getInt("total") %></h1>
                    <% } 
                        rs.close();
                    %>
                    <p>Karya Disetujui</p>
                </div>
                
                <div class="artwork-card" style="text-align: center;">
                    <%
                        String sql3 = "SELECT COUNT(*) as total FROM karya_seni WHERE seniman_id=" + senimanId + " AND status='terjual'";
                        rs = stmt.executeQuery(sql3);
                        if (rs.next()) {
                    %>
                    <h1 style="color: #e17055; font-size: 48px;"><%= rs.getInt("total") %></h1>
                    <% } 
                        rs.close();
                    %>
                    <p>Karya Terjual</p>
                </div>
                
                <div class="artwork-card" style="text-align: center;">
                    <%
                        String sql4 = "SELECT SUM(t.jumlah) as total FROM transaksi t " +
                                     "JOIN karya_seni k ON t.karya_id = k.id " +
                                     "WHERE k.seniman_id=" + senimanId + " AND t.status_pembayaran='lunas'";
                        rs = stmt.executeQuery(sql4);
                        if (rs.next()) {
                            double total = rs.getDouble("total");
                    %>
                    <h1 style="color: #fd79a8; font-size: 36px;">Rp <%= String.format("%,.0f", total) %></h1>
                    <% } else { %>
                    <h1 style="color: #fd79a8; font-size: 36px;">Rp 0</h1>
                    <% } 
                        if (rs != null) rs.close();
                    %>
                    <p>Total Penjualan</p>
                </div>
            </div>
        </div>

        <%-- Upload Karya Baru --%>
        <div class="card">
            <h3><i class="fas fa-plus-circle"></i> Upload Karya Baru</h3>
            <p style="margin-bottom: 20px;">Unggah karya seni terbaru Anda untuk ditampilkan di galeri.</p>
            <a href="upload_karya.jsp" class="btn btn-primary">
                <i class="fas fa-upload"></i> Upload Karya Baru
            </a>
        </div>

        <%-- Daftar Karya Saya (AKTIF) --%>
        <div class="card">
            <h3><i class="fas fa-images"></i> Daftar Karya Saya</h3>
            <%
                // TAMBAH: AND deleted = 0
                String sqlKarya = "SELECT * FROM karya_seni WHERE seniman_id=" + senimanId + 
                                 " AND deleted = 0" +  // <-- INI YANG DITAMBAH
                                 " ORDER BY CASE status WHEN 'pending' THEN 1 WHEN 'disetujui' THEN 2 " +
                                 "WHEN 'terjual' THEN 3 ELSE 4 END, tanggal_upload DESC";
                rs = stmt.executeQuery(sqlKarya);
            %>
            
            <% if (!rs.isBeforeFirst()) { %>
                <div style="text-align: center; padding: 40px; color: #5d4a9c;">
                    <i class="fas fa-paint-brush" style="font-size: 48px; opacity: 0.5;"></i>
                    <h3>Belum ada karya. Upload karya pertama Anda!</h3>
                </div>
            <% } else { %>
                <div class="gallery">
                    <% while (rs.next()) { 
                        int karyaId = rs.getInt("id");
                        String judul = rs.getString("judul");
                        String deskripsi = rs.getString("deskripsi");
                        double harga = rs.getDouble("harga");
                        String status = rs.getString("status");
                        String gambarDB = rs.getString("gambar");
                        String imgSrc = gambarDB;
                        
                        // AUTO IMAGE LOGIC (sama seperti sebelumnya)
                        if (gambarDB == null || gambarDB.trim().isEmpty()) {
                            try {
                                String uploadPath = application.getRealPath("/") + "uploads/";
                                java.io.File uploadDir = new java.io.File(uploadPath);
                                
                                if (uploadDir.exists()) {
                                    String pattern1 = karyaId + "_";
                                    String pattern2 = judul.replaceAll("[^a-zA-Z0-9]", "_").toLowerCase();
                                    
                                    java.io.File[] files = uploadDir.listFiles();
                                    if (files != null) {
                                        for (java.io.File file : files) {
                                            String fileName = file.getName().toLowerCase();
                                            if (fileName.endsWith(".jpg") || fileName.endsWith(".jpeg") || 
                                                fileName.endsWith(".png") || fileName.endsWith(".gif")) {
                                                if (fileName.startsWith(pattern1) || fileName.contains("_" + karyaId + ".")) {
                                                    imgSrc = "uploads/" + file.getName();
                                                    break;
                                                }
                                                if (fileName.startsWith(pattern2) || fileName.contains(pattern2.replace("_", ""))) {
                                                    imgSrc = "uploads/" + file.getName();
                                                    break;
                                                }
                                            }
                                        }
                                        if (imgSrc.equals(gambarDB)) {
                                            for (java.io.File file : files) {
                                                String fileName = file.getName().toLowerCase();
                                                if (fileName.endsWith(".jpg") || fileName.endsWith(".png")) {
                                                    imgSrc = "uploads/" + file.getName();
                                                    break;
                                                }
                                            }
                                        }
                                    }
                                }
                            } catch(Exception e) {}
                            
                            if (imgSrc == null || imgSrc.trim().isEmpty()) {
                                imgSrc = "https://via.placeholder.com/400x300/9c88ff/ffffff?text=" + 
                                       java.net.URLEncoder.encode(judul, "UTF-8");
                            }
                        }
                    %>
                    
                    <div class="artwork-card">
                        <img src="<%= imgSrc %>" 
                             alt="<%= judul %>" 
                             class="artwork-img"
                             onerror="this.src='https://via.placeholder.com/400x300/9c88ff/ffffff?text=<%= java.net.URLEncoder.encode(judul, "UTF-8") %>'">
                        <div class="artwork-info">
                            <h4><%= judul %></h4>
                            <p><%= deskripsi.length() > 100 ? deskripsi.substring(0, 100) + "..." : deskripsi %></p>
                            <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 15px;">
                                <span class="artwork-price">Rp <%= String.format("%,.0f", harga) %></span>
                                <span class="status status-<%= status %>">
                                    <%= status %>
                                </span>
                            </div>
                            <div style="margin-top: 15px; display: flex; gap: 10px;">
                                <% if (status.equals("disetujui")) { %>
                                <a href="transaksi.jsp?karya_id=<%= karyaId %>" 
                                   class="btn btn-success" style="padding: 5px 15px; font-size: 12px;">
                                   <i class="fas fa-shopping-cart"></i> Beli
                                </a>
                                <% } %>
                                <a href="detail_karya.jsp?id=<%= karyaId %>" 
                                   class="btn btn-secondary" style="padding: 5px 15px; font-size: 12px;">
                                   <i class="fas fa-eye"></i> Detail
                                </a>
                                
                                <% if (status.equals("pending") || status.equals("disetujui")) { %>
                                <a href="edit_karya.jsp?id=<%= karyaId %>" 
                                   class="btn btn-warning" style="padding: 5px 15px; font-size: 12px; background: #f39c12; color: white;">
                                   <i class="fas fa-edit"></i> Edit
                                </a>
                                <button onclick="confirmDelete(<%= karyaId %>)" 
                                        class="btn btn-danger" style="padding: 5px 15px; font-size: 12px; background: #e74c3c; color: white;">
                                    <i class="fas fa-trash"></i> Hapus
                                </button>
                                <% } %>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
            <% } %>
        </div>
        <%-- ========== END DAFTAR KARYA SAYA ========== --%>

        <%-- ========== SECTION BARU: KARYA YANG DIHAPUS ========== --%>
        <div class="card" style="margin-top: 30px; background: #f8f9fa; border: 1px dashed #ddd;">
            <h3 style="color: #e74c3c;">
                <i class="fas fa-trash"></i> Arsip - Karya yang Dihapus
                <span style="font-size: 14px; color: #999; float: right;">
                    <i class="fas fa-info-circle"></i> Karya ini tidak ditampilkan di galeri publik
                </span>
            </h3>
            
            <%
            // Query untuk karya yang dihapus (soft delete)
            String sqlDeleted = "SELECT * FROM karya_seni WHERE seniman_id=" + senimanId + 
                               " AND deleted = 1 ORDER BY tanggal_upload DESC";
            
            ResultSet rsDeleted = null;
            try {
                rsDeleted = stmt.executeQuery(sqlDeleted);
            %>
            
            <% if (!rsDeleted.isBeforeFirst()) { %>
                <div style="text-align: center; padding: 30px; color: #999;">
                    <i class="fas fa-trash-alt" style="font-size: 48px; opacity: 0.3;"></i>
                    <h4>Tidak ada karya yang dihapus</h4>
                    <p>Karya yang Anda hapus akan muncul di sini</p>
                </div>
            <% } else { %>
                <div class="gallery" style="grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));">
                    <% while (rsDeleted.next()) { 
                        int delKaryaId = rsDeleted.getInt("id");
                        String delJudul = rsDeleted.getString("judul");
                        String delGambar = rsDeleted.getString("gambar");
                        String delStatus = rsDeleted.getString("status");
                        Timestamp delDate = rsDeleted.getTimestamp("tanggal_upload");
                    %>
                    
                    <div class="artwork-card" style="opacity: 0.8; background: #f5f5f5; position: relative;">
                        <!-- Badge Deleted -->
                        <div style="position: absolute; top: 10px; right: 10px; z-index: 2;">
                            <span style="background: #e74c3c; color: white; padding: 3px 8px; border-radius: 3px; font-size: 11px; display: flex; align-items: center; gap: 5px;">
                                <i class="fas fa-trash"></i> Dihapus
                            </span>
                        </div>
                        
                        <!-- Gambar dengan overlay -->
                        <div style="position: relative;">
                            <img src="<%= delGambar != null && !delGambar.isEmpty() ? delGambar : "https://via.placeholder.com/400x300/cccccc/ffffff?text=No+Image" %>" 
                                 alt="<%= delJudul %>" 
                                 class="artwork-img"
                                 style="filter: grayscale(70%);">
                            <div style="position: absolute; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.1);"></div>
                        </div>
                        
                        <div class="artwork-info">
                            <h4 style="color: #666; text-decoration: line-through;"><%= delJudul %></h4>
                            <p style="color: #999; font-size: 12px; margin: 5px 0;">
                                <i class="far fa-calendar"></i> 
                                Dihapus: <%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(delDate) %>
                            </p>
                            <p style="color: #999; font-size: 12px;">
                                Status sebelumnya: 
                                <span class="status status-<%= delStatus %>" style="opacity: 0.7;">
                                    <%= delStatus %>
                                </span>
                            </p>
                            
                            <!-- Tombol Aksi -->
                            <div style="margin-top: 15px; display: flex; gap: 8px; flex-wrap: wrap;">
                                <a href="restore_karya.jsp?id=<%= delKaryaId %>" 
                                   class="btn btn-success" 
                                   style="padding: 5px 12px; font-size: 12px; flex: 1; text-align: center;"
                                   onclick="return confirm('Kembalikan karya ini?')">
                                   <i class="fas fa-trash-restore"></i> Restore
                                </a>
                                
                                <a href="permanent_delete.jsp?id=<%= delKaryaId %>" 
                                   class="btn btn-danger" 
                                   style="padding: 5px 12px; font-size: 12px; flex: 1; text-align: center; background: #c0392b;"
                                   onclick="return confirm('HAPUS PERMANEN?\\n\\nKarya akan dihapus selamanya dari database!\\nTindakan ini TIDAK DAPAT DIBATALKAN!')">
                                   <i class="fas fa-times-circle"></i> Hapus Permanen
                                </a>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
            <% } 
            
            if (rsDeleted != null) {
                rsDeleted.close();
            }
            } catch(Exception e) {
                out.println("<p style='color: #e74c3c; padding: 10px;'>Error loading deleted artworks: " + e.getMessage() + "</p>");
            }
            %>
            
            <div style="margin-top: 20px; padding: 15px; background: #fff3cd; border-radius: 5px; border-left: 4px solid #ffc107;">
                <h5><i class="fas fa-lightbulb"></i> Info:</h5>
                <ul style="margin: 10px 0 0 20px; color: #856404;">
                    <li>Karya di sini hanya bisa dilihat oleh Anda (tidak muncul di galeri publik)</li>
                    <li><strong>Restore</strong> = Kembalikan karya ke daftar aktif</li>
                    <li><strong>Hapus Permanen</strong> = Hapus selamanya dari database (tidak dapat dikembalikan)</li>
                    <li>Data akan otomatis dihapus permanen setelah 30 hari</li>
                </ul>
            </div>
        </div>
        <%-- ========== END SECTION BARU ========== --%>
        
        <%
            } catch (Exception e) {
                out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception e) {}
                if (stmt != null) try { stmt.close(); } catch (Exception e) {}
                if (con != null) try { con.close(); } catch (Exception e) {}
            }
        %>
    </div>
    
    <script>
        // Animasi untuk cards
        document.addEventListener('DOMContentLoaded', function() {
            const karyaCards = document.querySelectorAll('.artwork-card');
            karyaCards.forEach((card, index) => {
                card.style.animationDelay = (index * 0.1) + 's';
            });
        });
        
        // Fungsi CRUD
        function confirmDelete(karyaId) {
            if (confirm('Apakah Anda yakin ingin menghapus karya ini?')) {
                // Tampilkan loading
                showLoading();
                
                // Kirim request delete
                fetch('delete_karya.jsp?id=' + karyaId)
                    .then(response => {
                        if (response.ok) {
                            // Refresh halaman setelah 1 detik
                            setTimeout(() => {
                                window.location.href = 'seniman_dashboard.jsp?success=deleted';
                            }, 1000);
                        } else {
                            alert('Gagal menghapus karya');
                            hideLoading();
                        }
                    })
                    .catch(error => {
                        console.error('Error:', error);
                        alert('Terjadi kesalahan saat menghapus');
                        hideLoading();
                    });
            }
        }
        
        function showLoading() {
            // Buat overlay loading
            const overlay = document.createElement('div');
            overlay.id = 'loading-overlay';
            overlay.style.cssText = `
                position: fixed;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
                background: rgba(0,0,0,0.5);
                display: flex;
                justify-content: center;
                align-items: center;
                z-index: 9999;
            `;
            
            const spinner = document.createElement('div');
            spinner.innerHTML = `
                <div style="background: white; padding: 30px; border-radius: 10px; text-align: center;">
                    <i class="fas fa-spinner fa-spin" style="font-size: 40px; color: #9c88ff;"></i>
                    <p style="margin-top: 15px;">Menghapus karya...</p>
                </div>
            `;
            
            overlay.appendChild(spinner);
            document.body.appendChild(overlay);
        }
        
        function hideLoading() {
            const overlay = document.getElementById('loading-overlay');
            if (overlay) {
                overlay.remove();
            }
        }
        
        // Tambah event listener untuk tombol hapus
        document.addEventListener('DOMContentLoaded', function() {
            const deleteButtons = document.querySelectorAll('.btn-danger');
            deleteButtons.forEach(button => {
                button.addEventListener('click', function(e) {
                    e.preventDefault();
                    // Ambil karyaId dari onclick attribute
                    const onclickAttr = this.getAttribute('onclick');
                    const match = onclickAttr.match(/confirmDelete\((\d+)\)/);
                    if (match && match[1]) {
                        const karyaId = match[1];
                        confirmDelete(karyaId);
                    }
                });
            });
        });
    </script>
</body>
</html>