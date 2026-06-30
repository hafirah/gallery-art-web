<%@page import="java.sql.*"%>
<%
    // Cek login
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    int userId = (Integer) session.getAttribute("user_id");
    int karyaId = 0;
    String judul = "", seniman = "";
    double harga = 0;
    String gambar = "";
    
    // Ambil data karya
    if (request.getParameter("karya_id") != null) {
        karyaId = Integer.parseInt(request.getParameter("karya_id"));
        
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
            
            // Ambil detail karya
            String sql = "SELECT k.*, u.nama_lengkap as seniman_nama " +
                        "FROM karya_seni k " +
                        "JOIN users u ON k.seniman_id = u.id " +
                        "WHERE k.id=? AND k.status='disetujui' AND k.deleted=0";
            
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, karyaId);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                judul = rs.getString("judul");
                seniman = rs.getString("seniman_nama");
                harga = rs.getDouble("harga");
                gambar = rs.getString("gambar");
            } else {
                response.sendRedirect("index.jsp?error=karya_tidak_ditemukan");
                return;
            }
            
        } catch(Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch(Exception e) {}
            if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
            if (con != null) try { con.close(); } catch(Exception e) {}
        }
    } else {
        response.sendRedirect("index.jsp");
        return;
    }
    
    // Proses pembelian jika ada POST
    if ("POST".equals(request.getMethod())) {
        String namaPembeli = request.getParameter("nama_pembeli");
        String email = request.getParameter("email");
        String telepon = request.getParameter("telepon");
        String alamat = request.getParameter("alamat");
        String catatan = request.getParameter("catatan");
        
        Connection con = null;
        PreparedStatement pstmt = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
            
            // 1. Simpan transaksi
            String sqlTransaksi = "INSERT INTO transaksi (karya_id, pembeli_id, jumlah, status_pembayaran, metode_pembayaran, " +
                                 "nama_pembeli, email, telepon, alamat, catatan, tanggal_transaksi) " +
                                 "VALUES (?, ?, ?, 'pending', 'transfer_bank', ?, ?, ?, ?, ?, NOW())";
            
            pstmt = con.prepareStatement(sqlTransaksi);
            pstmt.setInt(1, karyaId);
            pstmt.setInt(2, userId);
            pstmt.setDouble(3, harga);
            pstmt.setString(4, namaPembeli);
            pstmt.setString(5, email);
            pstmt.setString(6, telepon);
            pstmt.setString(7, alamat);
            pstmt.setString(8, catatan);
            
            pstmt.executeUpdate();
            pstmt.close();
            
            // 2. Update status karya menjadi "terjual"
            String sqlUpdateKarya = "UPDATE karya_seni SET status='terjual' WHERE id=?";
            pstmt = con.prepareStatement(sqlUpdateKarya);
            pstmt.setInt(1, karyaId);
            pstmt.executeUpdate();
            
            // 3. Redirect ke halaman konfirmasi
            response.sendRedirect("konfirmasi_pembayaran.jsp?karya_id=" + karyaId);
            
        } catch(Exception e) {
            e.printStackTrace();
            out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
        } finally {
            if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
            if (con != null) try { con.close(); } catch(Exception e) {}
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pembelian Karya - Galeri Seni</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .checkout-container {
            max-width: 1000px;
            margin: 30px auto;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
        }
        .artwork-summary {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .checkout-form {
            background: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.1);
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #5d4a9c;
        }
        input, textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
            box-sizing: border-box;
        }
        .artwork-img-checkout {
            width: 100%;
            max-height: 300px;
            object-fit: cover;
            border-radius: 8px;
            margin-bottom: 20px;
        }
        .price-total {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 8px;
            margin-top: 20px;
        }
        .btn-checkout {
            background: #2ecc71;
            color: white;
            padding: 15px 30px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 18px;
            width: 100%;
            margin-top: 20px;
        }
        .btn-checkout:hover {
            background: #27ae60;
        }
        .bank-info {
            background: #e8f4fc;
            padding: 15px;
            border-radius: 5px;
            margin-top: 20px;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Checkout Pembelian</h1>
            </div>
            <div class="nav-links">
                <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
                <a href="seniman_dashboard.jsp"><i class="fas fa-arrow-left"></i> Kembali</a>
            </div>
        </nav>
        
        <div class="checkout-container">
            <!-- Ringkasan Karya -->
            <div class="artwork-summary">
                <h3><i class="fas fa-shopping-cart"></i> Ringkasan Pembelian</h3>
                
                <img src="<%= gambar != null && !gambar.isEmpty() ? gambar : "https://via.placeholder.com/400x300/9c88ff/ffffff?text=" + java.net.URLEncoder.encode(judul, "UTF-8") %>" 
                     alt="<%= judul %>" 
                     class="artwork-img-checkout">
                
                <h4><%= judul %></h4>
                <p><i class="fas fa-user"></i> Seniman: <strong><%= seniman %></strong></p>
                <p><i class="fas fa-info-circle"></i> Status: <span class="status status-disetujui">Tersedia</span></p>
                
                <div class="price-total">
                    <div style="display: flex; justify-content: space-between; margin-bottom: 10px;">
                        <span>Harga Karya:</span>
                        <span>Rp <%= String.format("%,.0f", harga) %></span>
                    </div>
                    <div style="display: flex; justify-content: space-between; margin-bottom: 10px;">
                        <span>Biaya Pengiriman:</span>
                        <span>Rp 50,000</span>
                    </div>
                    <div style="display: flex; justify-content: space-between; margin-bottom: 10px;">
                        <span>Biaya Administrasi:</span>
                        <span>Rp 25,000</span>
                    </div>
                    <hr>
                    <div style="display: flex; justify-content: space-between; font-size: 20px; font-weight: bold;">
                        <span>Total Pembayaran:</span>
                        <span style="color: #e74c3c;">Rp <%= String.format("%,.0f", harga + 75000) %></span>
                    </div>
                </div>
                
                <div class="bank-info">
                    <h5><i class="fas fa-university"></i> Transfer ke Rekening:</h5>
                    <p><strong>Bank ABC</strong><br>
                       No. Rek: 1234-5678-9012<br>
                       A/N: Galeri Seni Modern</p>
                    <p style="color: #e74c3c; font-size: 12px;">
                        <i class="fas fa-exclamation-triangle"></i> 
                        Harap transfer sesuai total di atas untuk proses verifikasi yang lebih cepat
                    </p>
                </div>
            </div>
            
            <!-- Form Pembeli -->
            <div class="checkout-form">
                <h3><i class="fas fa-user-circle"></i> Data Pembeli</h3>
                <form method="POST">
                    <div class="form-group">
                        <label for="nama_pembeli">Nama Lengkap *</label>
                        <input type="text" id="nama_pembeli" name="nama_pembeli" 
                               value="<%= session.getAttribute("nama_lengkap") != null ? session.getAttribute("nama_lengkap") : "" %>" 
                               required>
                    </div>
                    
                    <div class="form-group">
                        <label for="email">Email *</label>
                        <input type="email" id="email" name="email" 
                               value="<%= session.getAttribute("email") != null ? session.getAttribute("email") : "" %>" 
                               required>
                    </div>
                    
                    <div class="form-group">
                        <label for="telepon">Nomor Telepon *</label>
                        <input type="tel" id="telepon" name="telepon" 
                               placeholder="Contoh: 081234567890" 
                               required>
                    </div>
                    
                    <div class="form-group">
                        <label for="alamat">Alamat Pengiriman *</label>
                        <textarea id="alamat" name="alamat" rows="4" required
                                  placeholder="Alamat lengkap untuk pengiriman karya"></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label for="catatan">Catatan (Opsional)</label>
                        <textarea id="catatan" name="catatan" rows="3"
                                  placeholder="Catatan khusus untuk penjual"></textarea>
                    </div>
                    
                    <div class="form-group">
                        <label>Metode Pembayaran</label>
                        <div style="background: #f8f9fa; padding: 15px; border-radius: 5px;">
                            <div style="display: flex; align-items: center; margin-bottom: 10px;">
                                <input type="radio" id="transfer" name="metode" value="transfer_bank" checked style="margin-right: 10px;">
                                <label for="transfer" style="margin: 0;">
                                    <i class="fas fa-university"></i> Transfer Bank
                                </label>
                            </div>
                            <div style="display: flex; align-items: center;">
                                <input type="radio" id="cod" name="metode" value="cod" disabled style="margin-right: 10px;">
                                <label for="cod" style="margin: 0; color: #999;">
                                    <i class="fas fa-money-bill-wave"></i> Cash on Delivery (Coming Soon)
                                </label>
                            </div>
                        </div>
                    </div>
                    
                    <div style="background: #fff3cd; padding: 15px; border-radius: 5px; margin: 20px 0;">
                        <h5><i class="fas fa-info-circle"></i> Ketentuan Pembelian:</h5>
                        <ul style="margin: 10px 0 0 20px; font-size: 14px;">
                            <li>Pembelian tidak dapat dibatalkan setelah pembayaran</li>
                            <li>Karya akan dikirim dalam 3-5 hari kerja setelah pembayaran dikonfirmasi</li>
                            <li>Garansi keaslian karya selama 30 hari</li>
                            <li>Pengembalian hanya untuk karya yang rusak saat pengiriman</li>
                        </ul>
                    </div>
                    
                    <div style="display: flex; align-items: center; margin: 20px 0;">
                        <input type="checkbox" id="agree" required style="margin-right: 10px;">
                        <label for="agree" style="margin: 0;">
                            Saya setuju dengan ketentuan pembelian di atas
                        </label>
                    </div>
                    
                    <button type="submit" class="btn-checkout">
                        <i class="fas fa-lock"></i> Lanjutkan ke Pembayaran
                    </button>
                </form>
            </div>
        </div>
    </div>
</body>
</html>