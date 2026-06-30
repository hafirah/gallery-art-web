<%@page import="java.sql.*"%>
<%
    // Cek session login
    if (session.getAttribute("role") == null || !session.getAttribute("role").equals("admin")) {
        response.sendRedirect("login.jsp?role=admin");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Persetujuan - Galeri Seni</title>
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
        
        .tab-container {
            margin-bottom: 20px;
        }
        
        .tab-buttons {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }
        
        .tab-button {
            padding: 10px 20px;
            background: #f5f5f5;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
        }
        
        .tab-button.active {
            background: #9c88ff;
            color: white;
        }
        
        .tab-content {
            display: none;
        }
        
        .tab-content.active {
            display: block;
        }
        
        /* Tombol lihat bukti */
        .btn-view-bukti {
            background: #3498db;
            color: white;
            padding: 5px 10px;
            border-radius: 12px;
            text-decoration: none;
            font-size: 11px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: all 0.3s ease;
        }
        
        .btn-view-bukti:hover {
            background: #2980b9;
            transform: translateY(-2px);
        }
        
        .status-upload {
            font-size: 11px;
            padding: 3px 8px;
            border-radius: 10px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }
        
        .status-upload.uploaded {
            background: #f6b93b;
            color: #333;
        }
        
        .status-upload.not-uploaded {
            background: #e74c3c;
            color: white;
        }
    </style>
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Persetujuan Admin</h1>
            </div>
            <div class="nav-links">
                <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
                <a href="admin_dashboard.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
                <a href="persetujuan.jsp" class="active"><i class="fas fa-check-circle"></i> Persetujuan</a>
                <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
            </div>
        </nav>

        <% 
            Connection con = null;
            Statement stmt = null;
            ResultSet rs = null;
            
            try {
                Class.forName("com.mysql.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
                stmt = con.createStatement();
        %>
        
        <!-- TAB NAVIGASI -->
        <div class="tab-container">
            <div class="tab-buttons">
                <button class="tab-button active" onclick="showTab('karya')">
                    <i class="fas fa-paint-brush"></i> Karya Seni (<%
                        String countKarya = "SELECT COUNT(*) as total FROM karya_seni WHERE status='pending'";
                        rs = stmt.executeQuery(countKarya);
                        if (rs.next()) {
                            out.print(rs.getInt("total"));
                        }
                        rs.close();
                    %>)
                </button>
                <button class="tab-button" onclick="showTab('transaksi')">
                    <i class="fas fa-shopping-cart"></i> Transaksi (<%
                        String countTransaksi = "SELECT COUNT(*) as total FROM transaksi WHERE status_pembayaran='pending'";
                        rs = stmt.executeQuery(countTransaksi);
                        if (rs.next()) {
                            out.print(rs.getInt("total"));
                        }
                        rs.close();
                    %>)
                </button>
            </div>
            
           <!-- TAB 1: KARYA SENI -->
<div id="tab-karya" class="tab-content active">
    <div class="card">
        <h3><i class="fas fa-paint-brush"></i> Karya Seni Menunggu Persetujuan</h3>
        <%
            String sqlKarya = "SELECT ks.*, u.nama_lengkap, " +
                             "CASE WHEN ks.deleted = 1 THEN 'text-decoration: line-through; color: #999;' " +
                             "ELSE '' END as row_style " +
                             "FROM karya_seni ks " +
                             "JOIN users u ON ks.seniman_id = u.id " +
                             "WHERE ks.status='pending' " +
                             "ORDER BY ks.deleted, ks.tanggal_upload DESC";
            rs = stmt.executeQuery(sqlKarya);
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
</div>
            
            <!-- TAB 2: TRANSAKSI - UPDATE DI SINI -->
            <div id="tab-transaksi" class="tab-content">
                <div class="card">
                    <h3><i class="fas fa-shopping-cart"></i> Transaksi Menunggu Verifikasi</h3>
                    <%
                        String sqlTransaksi = "SELECT t.*, k.judul, u.nama_lengkap as pembeli, " +
                                             "u.email as email_pembeli, " +
                                             "CASE " +
                                             "  WHEN t.bukti_file IS NOT NULL THEN 'uploaded' " +
                                             "  ELSE 'not_uploaded' " +
                                             "END as bukti_status " +
                                             "FROM transaksi t " +
                                             "JOIN karya_seni k ON t.karya_id = k.id " +
                                             "JOIN users u ON t.pembeli_id = u.id " +
                                             "WHERE t.status_pembayaran='pending' " +
                                             "ORDER BY t.tanggal_transaksi DESC";
                        rs = stmt.executeQuery(sqlTransaksi);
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
                                    <th>Tanggal Transaksi</th>
                                    <th>Bukti Transfer</th>
                                    <th>Status Bukti</th>
                                    <th>Aksi</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% while (rs.next()) { 
                                    String buktiStatus = rs.getString("bukti_status");
                                    boolean hasBukti = "uploaded".equals(buktiStatus);
                                %>
                                <tr>
                                    <td>#<%= rs.getInt("id") %></td>
                                    <td>
                                        <strong><%= rs.getString("judul") %></strong>
                                    </td>
                                    <td>
                                        <%= rs.getString("pembeli") %><br>
                                        <small style="color: #666;"><%= rs.getString("email_pembeli") %></small>
                                    </td>
                                    <td style="font-weight: bold;">
                                        Rp <%= String.format("%,.0f", rs.getDouble("jumlah")) %>
                                    </td>
                                    <td style="font-size: 12px;">
                                        <%= rs.getTimestamp("tanggal_transaksi") != null ? 
                                            rs.getTimestamp("tanggal_transaksi").toString().substring(0, 16) : "-" %>
                                    </td>
                                    <td>
                                        <% if (hasBukti) { %>
                                            <a href="view_bukti.jsp?id=<%= rs.getInt("id") %>" 
                                               target="_blank" class="btn-view-bukti">
                                                <i class="fas fa-file-invoice"></i> Lihat Bukti
                                            </a>
                                        <% } else { %>
                                            <span class="status-upload not-uploaded">
                                                <i class="fas fa-exclamation-triangle"></i> Belum Upload
                                            </span>
                                        <% } %>
                                    </td>
                                    <td>
                                        <span class="status-upload <%= hasBukti ? "uploaded" : "not-uploaded" %>">
                                            <i class="fas fa-<%= hasBukti ? "check" : "times" %>"></i>
                                            <%= hasBukti ? "Sudah Upload" : "Belum Upload" %>
                                        </span>
                                    </td>
                                    <td>
                                        <% if (hasBukti) { %>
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
                                                <i class="fas fa-clock"></i> Menunggu upload bukti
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
                
                <!-- Tambahan: Transaksi yang sudah diverifikasi -->
                <div class="card" style="margin-top: 20px;">
                    <h3><i class="fas fa-history"></i> Riwayat Verifikasi Transaksi</h3>
                    <%
                        String sqlHistory = "SELECT t.*, k.judul, u.nama_lengkap as pembeli, " +
                                           "CASE t.status_pembayaran " +
                                           "  WHEN 'lunas' THEN 'Disetujui' " +
                                           "  WHEN 'ditolak' THEN 'Ditolak' " +
                                           "  ELSE t.status_pembayaran " +
                                           "END as status_text " +
                                           "FROM transaksi t " +
                                           "JOIN karya_seni k ON t.karya_id = k.id " +
                                           "JOIN users u ON t.pembeli_id = u.id " +
                                           "WHERE t.status_pembayaran IN ('lunas', 'ditolak') " +
                                           "ORDER BY t.tanggal_transaksi DESC LIMIT 10";
                        rs = stmt.executeQuery(sqlHistory);
                    %>
                    
                    <% if (!rs.isBeforeFirst()) { %>
                        <div style="text-align: center; padding: 20px; color: #5d4a9c;">
                            <i class="fas fa-history" style="font-size: 36px; opacity: 0.5;"></i>
                            <h4>Belum ada riwayat verifikasi</h4>
                        </div>
                    <% } else { %>
                        <table class="table">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Karya</th>
                                    <th>Pembeli</th>
                                    <th>Jumlah</th>
                                    <th>Status</th>
                                    <th>Tanggal</th>
                                    <th>Bukti</th>
                                </tr>
                            </thead>
                            <tbody>
                                <% while (rs.next()) { 
                                    String status = rs.getString("status_pembayaran");
                                    String statusText = rs.getString("status_text");
                                %>
                                <tr>
                                    <td>#<%= rs.getInt("id") %></td>
                                    <td><%= rs.getString("judul") %></td>
                                    <td><%= rs.getString("pembeli") %></td>
                                    <td>Rp <%= String.format("%,.0f", rs.getDouble("jumlah")) %></td>
                                    <td>
                                        <span class="status <%= "lunas".equals(status) ? "approved" : "rejected" %>">
                                            <%= statusText %>
                                        </span>
                                    </td>
                                    <td style="font-size: 12px;">
                                        <%= rs.getTimestamp("tanggal_transaksi") != null ? 
                                            rs.getTimestamp("tanggal_transaksi").toString().substring(0, 16) : "-" %>
                                    </td>
                                    <td>
                                        <% 
                                            byte[] buktiBytes = rs.getBytes("bukti_file");
                                            if (buktiBytes != null) {
                                        %>
                                        <a href="view_bukti.jsp?id=<%= rs.getInt("id") %>" 
                                           target="_blank" class="btn-view-bukti">
                                            <i class="fas fa-eye"></i> Lihat
                                        </a>
                                        <% } else { %>
                                            <span style="color: #999; font-size: 11px;">Tidak ada</span>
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
            </div>
        </div>
        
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
        function showTab(tabName) {
            // Sembunyikan semua tab
            document.querySelectorAll('.tab-content').forEach(tab => {
                tab.classList.remove('active');
            });
            
            // Tampilkan tab yang dipilih
            document.getElementById('tab-' + tabName).classList.add('active');
            
            // Update tombol aktif
            document.querySelectorAll('.tab-button').forEach(button => {
                button.classList.remove('active');
            });
            event.currentTarget.classList.add('active');
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            // Jika ada parameter tab di URL
            const urlParams = new URLSearchParams(window.location.search);
            const tabParam = urlParams.get('tab');
            if (tabParam === 'transaksi') {
                showTab('transaksi');
            }
        });
    </script>
</body>
</html>