<%@page import="java.sql.*"%>
<%
    // Cek session login
    if (session.getAttribute("role") == null || !session.getAttribute("role").equals("admin")) {
        response.sendRedirect("login.jsp?role=admin");
        return;
    }
    
    Connection con = null;
    Statement stmt = null;
    ResultSet rs = null;
    
    try {
        Class.forName("com.mysql.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        stmt = con.createStatement();
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Dashboard Admin - Galeri Seni</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .action-buttons {
            display: flex;
            gap: 8px;
            justify-content: center;
        }

        .btn-approve-transaksi {
            background: linear-gradient(135deg, #78e08f 0%, #38ada9 100%);
            color: white;
            padding: 6px 12px;
            border-radius: 20px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s ease;
            box-shadow: 0 3px 6px rgba(120, 224, 143, 0.3);
        }

        .btn-approve-transaksi:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(120, 224, 143, 0.5);
            background: linear-gradient(135deg, #38ada9 0%, #78e08f 100%);
        }

        .btn-reject-transaksi {
            background: linear-gradient(135deg, #fd79a8 0%, #e84393 100%);
            color: white;
            padding: 6px 12px;
            border-radius: 20px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s ease;
            box-shadow: 0 3px 6px rgba(253, 121, 168, 0.3);
        }

        .btn-reject-transaksi:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(253, 121, 168, 0.5);
            background: linear-gradient(135deg, #e84393 0%, #fd79a8 100%);
        }
    </style>
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Dashboard Admin</h1>
            </div>
            <div class="nav-links">
                <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
                <a href="admin_dashboard.jsp" class="active"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                <a href="persetujuan.jsp"><i class="fas fa-check-circle"></i> Persetujuan</a>
                <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
            </div>
        </nav>

        <%-- ========== STATISTIK GALERI ========== --%>
        <div class="card">
            <h3><i class="fas fa-chart-bar"></i> Statistik Galeri</h3>
            <div class="gallery">
                <!-- Statistik 1: Total Karya -->
                <div class="artwork-card" style="text-align: center;">
                    <%
                        String sqlStat1 = "SELECT COUNT(*) as total FROM karya_seni";
                        rs = stmt.executeQuery(sqlStat1);
                        if (rs.next()) {
                    %>
                    <h1 style="color: #9c88ff; font-size: 48px;"><%= rs.getInt("total") %></h1>
                    <% } 
                        rs.close();
                    %>
                    <p>Total Karya</p>
                </div>
                
                <!-- Statistik 2: Karya Menunggu -->
                <div class="artwork-card" style="text-align: center;">
                    <%
                        String sqlStat2 = "SELECT COUNT(*) as total FROM karya_seni WHERE status='pending'";
                        rs = stmt.executeQuery(sqlStat2);
                        if (rs.next()) {
                    %>
                    <h1 style="color: #fd79a8; font-size: 48px;"><%= rs.getInt("total") %></h1>
                    <% } 
                        rs.close();
                    %>
                    <p>Karya Menunggu</p>
                </div>
                
                <!-- Statistik 3: Transaksi Menunggu -->
                <div class="artwork-card" style="text-align: center;">
                    <%
                        String sqlStat3 = "SELECT COUNT(*) as total FROM transaksi WHERE status_pembayaran='pending'";
                        rs = stmt.executeQuery(sqlStat3);
                        if (rs.next()) {
                    %>
                    <h1 style="color: #f6b93b; font-size: 48px;"><%= rs.getInt("total") %></h1>
                    <% } 
                        rs.close();
                    %>
                    <p>Transaksi Menunggu</p>
                </div>
                
                <!-- Statistik 4: Total Penjualan -->
                <div class="artwork-card" style="text-align: center;">
                    <%
                        String sqlStat4 = "SELECT SUM(jumlah) as total FROM transaksi WHERE status_pembayaran='lunas'";
                        rs = stmt.executeQuery(sqlStat4);
                        if (rs.next()) {
                            double total = rs.getDouble("total");
                    %>
                    <h1 style="color: #78e08f; font-size: 36px;">Rp <%= String.format("%,.0f", total) %></h1>
                    <% } 
                        rs.close();
                    %>
                    <p>Total Penjualan</p>
                </div>
            </div>
        </div>

        <%-- ========== KARYA MENUNGGU PERSETUJUAN ========== --%>
        <div class="card">
            <h3><i class="fas fa-clock"></i> Karya Menunggu Persetujuan</h3>
            <%
               String sqlPending = "SELECT ks.*, u.nama_lengkap, " +
                   "CASE WHEN ks.deleted = 1 THEN 'text-decoration: line-through; color: #999;' " +
                   "ELSE '' END as row_style " +
                   "FROM karya_seni ks " +
                   "JOIN users u ON ks.seniman_id = u.id " +  
                   "WHERE ks.status='pending' " +
                   "ORDER BY ks.deleted, ks.tanggal_upload DESC";
                rs = stmt.executeQuery(sqlPending);
            %>
            
            <% if (!rs.isBeforeFirst()) { %>
                <div style="text-align: center; padding: 40px; color: #5d4a9c;">
                    <i class="fas fa-check-circle" style="font-size: 48px; opacity: 0.5;"></i>
                    <h3>Tidak ada karya yang menunggu persetujuan</h3>
                </div>
            <% } else { %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Gambar</th>
                            <th>Judul</th>
                            <th>Seniman</th>
                            <th>Harga</th>
                            <th>Tanggal Upload</th>
                            <th>Status</th>
                            <th>Aksi</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% while (rs.next()) { %>
                        <tr>
                            <td>
                                <img src="<%= rs.getString("gambar") %>" 
                                     alt="<%= rs.getString("judul") %>" 
                                     style="width: 80px; height: 80px; object-fit: cover; border-radius: 10px;"
                                     onerror="this.src='https://via.placeholder.com/80x80/9c88ff/ffffff?text=IMG'">
                            </td>
                            <td style="<%= rs.getString("row_style") %>">
                                <strong><%= rs.getString("judul") %></strong>
                                <% if (rs.getInt("deleted") == 1) { %>
                                    <br><span style="color: #e74c3c; font-size: 12px;">
                                        <i class="fas fa-trash"></i> Deleted
                                    </span>
                                <% } %>
                            </td>
                            <td><%= rs.getString("nama_lengkap") %></td>
                            <td>Rp <%= String.format("%,.0f", rs.getDouble("harga")) %></td>
                            <td><%= rs.getTimestamp("tanggal_upload") %></td>
                            <td>
                                <span class="status pending">Pending</span>
                            </td>
                            <td>
                                <div class="action-buttons">
                                    <a href="approve_karya.jsp?id=<%= rs.getInt("id") %>&action=approve" 
                                       class="btn-approve-transaksi" 
                                       title="Setujui Karya">
                                        <i class="fas fa-check"></i> Setujui
                                    </a>
                                    <a href="approve_karya.jsp?id=<%= rs.getInt("id") %>&action=reject" 
                                       class="btn-reject-transaksi" 
                                       title="Tolak Karya">
                                        <i class="fas fa-times"></i> Tolak
                                    </a>
                                </div>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } 
               rs.close();
            %>
        </div>

        <%-- ========== KARYA DISETUJUI ========== --%>
        <div class="card">
            <h3><i class="fas fa-check-circle" style="color: #78e08f;"></i> Karya Disetujui</h3>
            <%
               String sqlApproved = "SELECT ks.*, u.nama_lengkap " +
                    "FROM karya_seni ks " +
                    "JOIN users u ON ks.seniman_id = u.id " + 
                    "WHERE ks.status='approved' " +
                    "ORDER BY ks.tanggal_upload DESC LIMIT 10";
                rs = stmt.executeQuery(sqlApproved);
            %>
            
            <% if (!rs.isBeforeFirst()) { %>
                <div style="text-align: center; padding: 40px; color: #5d4a9c;">
                    <i class="fas fa-check-circle" style="font-size: 48px; opacity: 0.5; color: #78e08f;"></i>
                    <h3>Belum ada karya yang disetujui</h3>
                </div>
            <% } else { %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Gambar</th>
                            <th>Judul</th>
                            <th>Seniman</th>
                            <th>Harga</th>
                            <th>Tanggal Upload</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% while (rs.next()) { %>
                        <tr>
                            <td>
                                <img src="<%= rs.getString("gambar") %>" 
                                     alt="<%= rs.getString("judul") %>" 
                                     style="width: 80px; height: 80px; object-fit: cover; border-radius: 10px;"
                                     onerror="this.src='https://via.placeholder.com/80x80/9c88ff/ffffff?text=IMG'">
                            </td>
                            <td><strong><%= rs.getString("judul") %></strong></td>
                            <td><%= rs.getString("nama_lengkap") %></td>
                            <td>Rp <%= String.format("%,.0f", rs.getDouble("harga")) %></td>
                            <td><%= rs.getTimestamp("tanggal_upload") %></td>
                            <td>
                                <span class="status approved">Disetujui</span>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } 
               rs.close();
            %>
        </div>

        <%-- ========== KARYA DITOLAK ========== --%>
        <div class="card">
            <h3><i class="fas fa-times-circle" style="color: #fd79a8;"></i> Karya Ditolak</h3>
            <%
              String sqlRejected = "SELECT ks.*, u.nama_lengkap " +
                    "FROM karya_seni ks " +
                    "JOIN users u ON ks.seniman_id = u.id " +  
                    "WHERE ks.status='rejected' " +
                    "ORDER BY ks.tanggal_upload DESC LIMIT 10";
                rs = stmt.executeQuery(sqlRejected);
            %>
            
            <% if (!rs.isBeforeFirst()) { %>
                <div style="text-align: center; padding: 40px; color: #5d4a9c;">
                    <i class="fas fa-times-circle" style="font-size: 48px; opacity: 0.5; color: #fd79a8;"></i>
                    <h3>Belum ada karya yang ditolak</h3>
                </div>
            <% } else { %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Gambar</th>
                            <th>Judul</th>
                            <th>Seniman</th>
                            <th>Tanggal Upload</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% while (rs.next()) { %>
                        <tr>
                            <td>
                                <img src="<%= rs.getString("gambar") %>" 
                                     alt="<%= rs.getString("judul") %>" 
                                     style="width: 80px; height: 80px; object-fit: cover; border-radius: 10px;"
                                     onerror="this.src='https://via.placeholder.com/80x80/9c88ff/ffffff?text=IMG'">
                            </td>
                            <td><strong><%= rs.getString("judul") %></strong></td>
                            <td><%= rs.getString("nama_lengkap") %></td>
                            <td><%= rs.getTimestamp("tanggal_upload") %></td>
                            <td>
                                <span class="status rejected">Ditolak</span>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } 
               rs.close();
            %>
        </div>

      <%-- ========== TRANSAKSI MENUNGGU PERSETUJUAN ========== --%>
<div class="card">
    <h3><i class="fas fa-hourglass-half" style="color: #f6b93b;"></i> Transaksi Menunggu Verifikasi</h3>
    <%
        String sqlTransaksiPendingList = "SELECT t.*, k.judul, u.nama_lengkap as pembeli, u.email, " +
                                       "CASE " +
                                       "  WHEN t.bukti_file IS NOT NULL THEN 'ada' " +
                                       "  ELSE 'tidak' " +
                                       "END as ada_bukti " +
                                       "FROM transaksi t " +
                                       "JOIN karya_seni k ON t.karya_id = k.id " +
                                       "JOIN users u ON t.pembeli_id = u.id " +
                                       "WHERE t.status_pembayaran='pending' " +
                                       "ORDER BY t.tanggal_transaksi DESC LIMIT 10";
        rs = stmt.executeQuery(sqlTransaksiPendingList);
    %>
    
    <% if (!rs.isBeforeFirst()) { %>
        <div style="text-align: center; padding: 40px; color: #5d4a9c;">
            <i class="fas fa-check-circle" style="font-size: 48px; opacity: 0.5;"></i>
            <h3>Tidak ada transaksi yang menunggu verifikasi</h3>
        </div>
    <% } else { %>
        <table class="table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Karya</th>
                    <th>Pembeli</th>
                    <th>Jumlah</th>
                    <th>Bukti</th>
                    <th>Tanggal</th>
                    <th>Aksi</th>
                </tr>
            </thead>
            <tbody>
                <% while (rs.next()) { 
                    String adaBukti = rs.getString("ada_bukti");
                %>
                <tr>
                    <td>#<%= rs.getInt("id") %></td>
                    <td><%= rs.getString("judul") %></td>
                    <td>
                        <%= rs.getString("pembeli") %><br>
                        <small style="color: #666;"><%= rs.getString("email") %></small>
                    </td>
                    <td>Rp <%= String.format("%,.0f", rs.getDouble("jumlah")) %></td>
                    <td>
                        <% if ("ada".equals(adaBukti)) { %>
                            <a href="view_bukti.jsp?id=<%= rs.getInt("id") %>" 
                               target="_blank" class="btn-view-bukti-admin">
                                <i class="fas fa-file-invoice"></i> Lihat Bukti
                            </a>
                        <% } else { %>
                            <span style="color: #e74c3c; font-size: 12px;">
                                <i class="fas fa-exclamation-triangle"></i> Belum Upload
                            </span>
                        <% } %>
                    </td>
                    <td><%= rs.getTimestamp("tanggal_transaksi") %></td>
                    <td>
                        <% if ("ada".equals(adaBukti)) { %>
                            <div class="action-buttons">
                                <a href="approve_transaksi.jsp?id=<%= rs.getInt("id") %>&action=approve" 
                                   class="btn-approve-transaksi" 
                                   title="Setujui Pembayaran">
                                    <i class="fas fa-check"></i> Setujui
                                </a>
                                <a href="approve_transaksi.jsp?id=<%= rs.getInt("id") %>&action=reject" 
                                   class="btn-reject-transaksi" 
                                   title="Tolak Pembayaran">
                                    <i class="fas fa-times"></i> Tolak
                                </a>
                            </div>
                        <% } else { %>
                            <span style="color: #999; font-size: 12px;">
                                Menunggu upload bukti
                            </span>
                        <% } %>
                    </td>
                </tr>
                <% } %>
            </tbody>
        </table>
    <% } 
       rs.close();
    %>
</div>

        <%-- ========== TRANSAKSI TERBARU ========== --%>
        <div class="card">
            <h3><i class="fas fa-shopping-cart"></i> Transaksi Terbaru</h3>
            <%
                String sqlTransaksi = "SELECT t.*, k.judul, u.nama_lengkap as pembeli " +
                                     "FROM transaksi t " +
                                     "JOIN karya_seni k ON t.karya_id = k.id " +
                                     "JOIN users u ON t.pembeli_id = u.id " +
                                     "WHERE t.status_pembayaran='lunas' " +
                                     "ORDER BY t.tanggal_transaksi DESC LIMIT 10";
                rs = stmt.executeQuery(sqlTransaksi);
            %>
            
            <% if (!rs.isBeforeFirst()) { %>
                <div style="text-align: center; padding: 40px; color: #5d4a9c;">
                    <i class="fas fa-shopping-cart" style="font-size: 48px; opacity: 0.5;"></i>
                    <h3>Belum ada transaksi</h3>
                </div>
            <% } else { %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Karya</th>
                            <th>Pembeli</th>
                            <th>Jumlah</th>
                            <th>Metode</th>
                            <th>Status</th>
                            <th>Tanggal</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% while (rs.next()) { %>
                        <tr>
                            <td><%= rs.getString("judul") %></td>
                            <td><%= rs.getString("pembeli") %></td>
                            <td>Rp <%= String.format("%,.0f", rs.getDouble("jumlah")) %></td>
                            <td>
                                <span class="status <%= rs.getString("metode_pembayaran") %>">
                                    <%= rs.getString("metode_pembayaran") %>
                                </span>
                            </td>
                            <td>
                                <span class="status <%= rs.getString("status_pembayaran") %>">
                                    <%= rs.getString("status_pembayaran") %>
                                </span>
                            </td>
                            <td><%= rs.getTimestamp("tanggal_transaksi") %></td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } 
               rs.close();
            %>
        </div>
        
        <%
    } catch (Exception e) {
        out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
    } finally {
        // TUTUP KONEKSI DI AKHIR SAJA
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (stmt != null) try { stmt.close(); } catch (Exception e) {}
        if (con != null) try { con.close(); } catch (Exception e) {}
    }
%>
    </div>
    
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const stats = document.querySelectorAll('.artwork-card');
            stats.forEach((stat, index) => {
                stat.style.animationDelay = (index * 0.2) + 's';
            });
        });
    </script>
</body>
</html>