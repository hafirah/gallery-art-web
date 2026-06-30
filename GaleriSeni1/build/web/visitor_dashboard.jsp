<%-- visitor_dashboard.jsp --%>
<%@page import="java.sql.*"%>
<%
    // Cek session login visitor
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String user_id = session.getAttribute("user_id").toString();
    String nama_lengkap = session.getAttribute("nama_lengkap") != null ? session.getAttribute("nama_lengkap").toString() : "Visitor";
    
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
    <title>Dashboard Visitor - Galeri Seni</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        /* TAMBAHKAN INI DI DALAM <style> */
        .btn-approve-transaksi {
            background: linear-gradient(135deg, #78e08f 0%, #38ada9 100%);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 5px;
            transition: all 0.3s ease;
            box-shadow: 0 3px 6px rgba(120, 224, 143, 0.3);
            border: none;
            cursor: pointer;
        }

        .btn-approve-transaksi:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 10px rgba(120, 224, 143, 0.5);
            background: linear-gradient(135deg, #38ada9 0%, #78e08f 100%);
        }

        .btn-reject-transaksi {
            background: linear-gradient(135deg, #fd79a8 0%, #e84393 100%);
            color: white;
            padding: 8px 16px;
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
        
        .bukti-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin: 20px 0;
        }
        
        .upload-form {
            display: flex;
            gap: 10px;
            align-items: center;
            margin-top: 10px;
        }
        
        .file-input {
            padding: 8px;
            border: 1px solid #ddd;
            border-radius: 5px;
            flex-grow: 1;
        }
        
        .btn-upload {
            background: #3498db;
            color: white;
            padding: 8px 16px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-weight: 600;
        }
        
        .btn-upload:hover {
            background: #2980b9;
        }
        
        .status-badge {
            padding: 5px 10px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }
        
        .status-pending {
            background: #f6b93b;
            color: #333;
        }
        
        .status-uploaded {
            background: #78e08f;
            color: white;
        }
        
        .status-lunas {
            background: #27ae60;
            color: white;
        }
        
        .status-ditolak {
            background: #e74c3c;
            color: white;
        }
        
        .alert {
            padding: 15px;
            border-radius: 10px;
            margin: 15px 0;
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 14px;
        }
        
        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        
        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
    </style>
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Dashboard Visitor</h1>
            </div>
            <div class="nav-links">
                <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
                <a href="visitor_dashboard.jsp" class="active"><i class="fas fa-user"></i> Dashboard</a>
                <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
            </div>
        </nav>

        <div class="welcome-section">
            <h2>Halo, <%= nama_lengkap %>!</h2>
            <p>Kelola transaksi dan unggah bukti pembayaran Anda di sini.</p>
        </div>
            

     <%-- Notifikasi --%>
<%
    String success = request.getParameter("success");
    String error = request.getParameter("error");
    
    if (success != null) {
        String message = success.replace("+", " ");
%>
<div class="alert alert-success">
    <i class="fas fa-check-circle"></i> <%= message %>
</div>
<%
    } else if (error != null) {
        String message = error.replace("+", " ");
%>
<div class="alert alert-error">
    <i class="fas fa-exclamation-triangle"></i> <%= message %>
</div>
<%
    }
%>

        <%-- TRANSAKSI MENUNGGU BUKTI --%>
        <div class="card">
            <h3><i class="fas fa-clock"></i> Transaksi Menunggu Upload Bukti</h3>
            <%
                String sqlPending = "SELECT t.*, k.judul, k.gambar " +
                                   "FROM transaksi t " +
                                   "JOIN karya_seni k ON t.karya_id = k.id " +
                                   "WHERE t.pembeli_id = " + user_id + " " +
                                   "AND t.status_pembayaran = 'pending' " +
                                   "AND (t.bukti_file IS NULL OR t.bukti_file = '') " +
                                   "ORDER BY t.tanggal_transaksi DESC";
                rs = stmt.executeQuery(sqlPending);
            %>
            
            <% if (!rs.isBeforeFirst()) { %>
                <div style="text-align: center; padding: 20px; color: #5d4a9c;">
                    <i class="fas fa-check-circle" style="font-size: 36px; opacity: 0.5;"></i>
                    <h4>Tidak ada transaksi yang menunggu upload bukti</h4>
                </div>
            <% } else { %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Karya</th>
                            <th>Detail</th>
                            <th>Jumlah</th>
                            <th>Tanggal</th>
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
                                     style="width: 60px; height: 60px; object-fit: cover; border-radius: 8px;">
                            </td>
                            <td>
                                <strong><%= rs.getString("judul") %></strong><br>
                                <small>ID: #<%= rs.getInt("id") %></small>
                            </td>
                            <td style="font-weight: bold;">
                                Rp <%= String.format("%,.0f", rs.getDouble("jumlah")) %>
                            </td>
                            <td>
                                <%= rs.getTimestamp("tanggal_transaksi").toString().substring(0, 16) %>
                            </td>
                            <td>
                                <span class="status-badge status-pending">
                                    <i class="fas fa-clock"></i> Menunggu Bukti
                                </span>
                            </td>
                            <td>
                                <!-- TOMBOL UPLOAD INSTAN -->
                                <form action="proses_upload.jsp" method="post" style="margin: 0;">
                                    <input type="hidden" name="transaksi_id" value="<%= rs.getInt("id") %>">
                                    <button type="submit" class="btn-approve-transaksi" 
                                            style="width: 100%; padding: 10px 15px; font-size: 14px; margin: 0;">
                                        <i class="fas fa-cloud-upload-alt"></i> Upload Bukti
                                    </button>
                                </form>
                                <small style="color: #666; font-size: 11px; display: block; margin-top: 5px;">
                                    Klik untuk upload bukti pembayaran
                                </small>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } 
               rs.close();
            %>
        </div>

        <%-- TRANSAKSI SUDAH UPLOAD BUKTI --%>
        <div class="card">
            <h3><i class="fas fa-file-invoice"></i> Transaksi Sudah Upload Bukti</h3>
            <%
                String sqlUploaded = "SELECT t.*, k.judul, k.gambar, " +
                                    "CASE " +
                                    "  WHEN t.bukti_file IS NOT NULL THEN 'uploaded' " +
                                    "  ELSE 'not_uploaded' " +
                                    "END as bukti_status " +
                                    "FROM transaksi t " +
                                    "JOIN karya_seni k ON t.karya_id = k.id " +
                                    "WHERE t.pembeli_id = " + user_id + " " +
                                    "AND t.status_pembayaran = 'pending' " +
                                    "AND t.bukti_file IS NOT NULL " +
                                    "ORDER BY t.tanggal_upload_bukti DESC";
                rs = stmt.executeQuery(sqlUploaded);
            %>
            
            <% if (!rs.isBeforeFirst()) { %>
                <div style="text-align: center; padding: 20px; color: #5d4a9c;">
                    <i class="fas fa-file" style="font-size: 36px; opacity: 0.5;"></i>
                    <h4>Belum ada bukti yang diupload</h4>
                </div>
            <% } else { %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Karya</th>
                            <th>Detail</th>
                            <th>Jumlah</th>
                            <th>Tanggal Upload</th>
                            <th>Status</th>
                            <th>Bukti</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% while (rs.next()) { %>
                        <tr>
                            <td>
                                <img src="<%= rs.getString("gambar") %>" 
                                     alt="<%= rs.getString("judul") %>" 
                                     style="width: 60px; height: 60px; object-fit: cover; border-radius: 8px;">
                            </td>
                            <td>
                                <strong><%= rs.getString("judul") %></strong><br>
                                <small>ID: #<%= rs.getInt("id") %></small>
                            </td>
                            <td>Rp <%= String.format("%,.0f", rs.getDouble("jumlah")) %></td>
                            <td>
                                <% if (rs.getTimestamp("tanggal_upload_bukti") != null) { %>
                                    <%= rs.getTimestamp("tanggal_upload_bukti").toString().substring(0, 16) %>
                                <% } else { %>
                                    -
                                <% } %>
                            </td>
                            <td>
                                <span class="status-badge status-uploaded">
                                    <i class="fas fa-check"></i> Bukti Terupload
                                </span>
                            </td>
                            <td>
                                <a href="view_bukti.jsp?id=<%= rs.getInt("id") %>" 
                                   target="_blank" class="btn-reject-transaksi" 
                                   style="text-decoration: none;">
                                    <i class="fas fa-eye"></i> Lihat Bukti
                                </a>
                            </td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            <% } 
               rs.close();
            %>
        </div>

        <%-- RIWAYAT TRANSAKSI --%>
        <div class="card">
            <h3><i class="fas fa-history"></i> Riwayat Transaksi</h3>
            <%
                String sqlHistory = "SELECT t.*, k.judul, k.gambar " +
                                   "FROM transaksi t " +
                                   "JOIN karya_seni k ON t.karya_id = k.id " +
                                   "WHERE t.pembeli_id = " + user_id + " " +
                                   "AND t.status_pembayaran IN ('lunas', 'ditolak') " +
                                   "ORDER BY t.tanggal_transaksi DESC LIMIT 10";
                rs = stmt.executeQuery(sqlHistory);
            %>
            
            <% if (!rs.isBeforeFirst()) { %>
                <div style="text-align: center; padding: 20px; color: #5d4a9c;">
                    <i class="fas fa-history" style="font-size: 36px; opacity: 0.5;"></i>
                    <h4>Belum ada riwayat transaksi</h4>
                </div>
            <% } else { %>
                <table class="table">
                    <thead>
                        <tr>
                            <th>Karya</th>
                            <th>Detail</th>
                            <th>Jumlah</th>
                            <th>Status</th>
                            <th>Tanggal</th>
                            <th>Bukti</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% while (rs.next()) { 
                            String status = rs.getString("status_pembayaran");
                        %>
                        <tr>
                            <td>
                                <img src="<%= rs.getString("gambar") %>" 
                                     alt="<%= rs.getString("judul") %>" 
                                     style="width: 60px; height: 60px; object-fit: cover; border-radius: 8px;">
                            </td>
                            <td>
                                <strong><%= rs.getString("judul") %></strong><br>
                                <small>ID: #<%= rs.getInt("id") %></small>
                            </td>
                            <td>Rp <%= String.format("%,.0f", rs.getDouble("jumlah")) %></td>
                            <td>
                                <% if ("lunas".equals(status)) { %>
                                    <span class="status-badge status-lunas">
                                        <i class="fas fa-check-circle"></i> Lunas
                                    </span>
                                <% } else { %>
                                    <span class="status-badge status-ditolak">
                                        <i class="fas fa-times-circle"></i> Ditolak
                                    </span>
                                <% } %>
                            </td>
                            <td>
                                <%= rs.getTimestamp("tanggal_transaksi").toString().substring(0, 16) %>
                            </td>
                            <td>
                                <% if (rs.getBytes("bukti_file") != null) { %>
                                    <a href="view_bukti.jsp?id=<%= rs.getInt("id") %>" 
                                       target="_blank" class="btn-reject-transaksi" 
                                       style="text-decoration: none;">
                                        <i class="fas fa-eye"></i> Lihat
                                    </a>
                                <% } else { %>
                                    <span style="color: #999;">-</span>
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

        <%
            } catch (Exception e) {
                out.println("<div class='alert alert-error'>Error: " + e.getMessage() + "</div>");
            } finally {
                if (rs != null) try { rs.close(); } catch (Exception e) {}
                if (stmt != null) try { stmt.close(); } catch (Exception e) {}
                if (con != null) try { con.close(); } catch (Exception e) {}
            }
        %>
    </div>
</body>
</html>