<%@page import="java.sql.*"%>
<%
    // Cek login
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    int karyaId = request.getParameter("karya_id") != null ? 
                  Integer.parseInt(request.getParameter("karya_id")) : 0;
    
    String judul = "", seniman = "";
    double harga = 0;
    
    if (karyaId > 0) {
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
            
            // Ambil data transaksi terbaru
            String sql = "SELECT t.*, k.judul, u.nama_lengkap as seniman " +
                        "FROM transaksi t " +
                        "JOIN karya_seni k ON t.karya_id = k.id " +
                        "JOIN users u ON k.seniman_id = u.id " +
                        "WHERE t.karya_id=? AND t.pembeli_id=? " +
                        "ORDER BY t.tanggal_transaksi DESC LIMIT 1";
            
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, karyaId);
            pstmt.setInt(2, (Integer) session.getAttribute("user_id"));
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                judul = rs.getString("judul");
                seniman = rs.getString("seniman");
                harga = rs.getDouble("jumlah");
            }
            
        } catch(Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch(Exception e) {}
            if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
            if (con != null) try { con.close(); } catch(Exception e) {}
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Konfirmasi Pembayaran - Galeri Seni</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .confirmation-container {
            max-width: 800px;
            margin: 50px auto;
            background: white;
            padding: 40px;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            text-align: center;
        }
        .success-icon {
            font-size: 80px;
            color: #2ecc71;
            margin-bottom: 20px;
        }
        .order-number {
            background: #f8f9fa;
            padding: 15px;
            border-radius: 8px;
            font-family: monospace;
            font-size: 18px;
            margin: 20px 0;
            border: 2px dashed #ddd;
        }
        .payment-steps {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin: 40px 0;
        }
        .step {
            text-align: center;
            padding: 20px;
            border-radius: 10px;
            background: #f8f9fa;
        }
        .step.active {
            background: #e8f4fc;
            border: 2px solid #3498db;
        }
        .step-number {
            width: 40px;
            height: 40px;
            background: #3498db;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-weight: bold;
        }
        .btn-upload-bukti {
            background: #3498db;
            color: white;
            padding: 15px 30px;
            border: none;
            border-radius: 5px;
            font-size: 16px;
            cursor: pointer;
            margin-top: 20px;
        }
        .btn-upload-bukti:hover {
            background: #2980b9;
        }
    </style>
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Konfirmasi Pembayaran</h1>
            </div>
            <div class="nav-links">
                <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
                <a href="seniman_dashboard.jsp"><i class="fas fa-tachometer-alt"></i> Dashboard</a>
            </div>
        </nav>
        
        <div class="confirmation-container">
            <div class="success-icon">
                <i class="fas fa-check-circle"></i>
            </div>
            
            <h2>Pesanan Berhasil Dibuat!</h2>
            <p style="font-size: 18px; color: #666; margin: 20px 0;">
                Terima kasih telah membeli karya <strong>"<%= judul %>"</strong>
            </p>
            
            <div class="order-number">
                <i class="fas fa-receipt"></i> 
                Kode Transaksi: TRX-<%= System.currentTimeMillis() %>
            </div>
            
            <div style="background: #e8f4fc; padding: 20px; border-radius: 10px; margin: 30px 0;">
                <h4><i class="fas fa-info-circle"></i> Detail Pesanan:</h4>
                <div style="text-align: left; max-width: 400px; margin: 20px auto;">
                    <div style="display: flex; justify-content: space-between; margin: 10px 0;">
                        <span>Karya:</span>
                        <span><%= judul %></span>
                    </div>
                    <div style="display: flex; justify-content: space-between; margin: 10px 0;">
                        <span>Seniman:</span>
                        <span><%= seniman %></span>
                    </div>
                    <div style="display: flex; justify-content: space-between; margin: 10px 0;">
                        <span>Total:</span>
                        <span style="font-weight: bold; color: #e74c3c;">Rp <%= String.format("%,.0f", harga + 75000) %></span>
                    </div>
                    <div style="display: flex; justify-content: space-between; margin: 10px 0;">
                        <span>Status:</span>
                        <span class="status status-pending">Menunggu Pembayaran</span>
                    </div>
                </div>
            </div>
            
            <div class="payment-steps">
                <div class="step active">
                    <div class="step-number">1</div>
                    <h4>Transfer</h4>
                    <p>Transfer ke rekening bank yang tersedia</p>
                </div>
                
                <div class="step">
                    <div class="step-number">2</div>
                    <h4>Upload Bukti</h4>
                    <p>Upload bukti transfer di dashboard</p>
                </div>
                
                <div class="step">
                    <div class="step-number">3</div>
                    <h4>Konfirmasi</h4>
                    <p>Tunggu konfirmasi dari admin</p>
                </div>
            </div>
            
            <div style="background: #f8f9fa; padding: 25px; border-radius: 10px; margin-top: 30px;">
                <h4><i class="fas fa-university"></i> Instruksi Pembayaran:</h4>
                <ol style="text-align: left; max-width: 600px; margin: 20px auto;">
                    <li>Transfer sejumlah <strong>Rp <%= String.format("%,.0f", harga + 75000) %></strong> ke rekening berikut:</li>
                    <div style="background: white; padding: 15px; border-radius: 5px; margin: 10px 0;">
                        <strong>Bank ABC</strong><br>
                        No. Rekening: 1234-5678-9012<br>
                        Atas Nama: Galeri Seni Modern
                    </div>
                    <li>Simpan bukti transfer (screenshot/photo)</li>
                    <li>Upload bukti transfer di menu <strong>Dashboard ? Riwayat Transaksi</strong></li>
                    <li>Tunggu konfirmasi dari admin (1-2 hari kerja)</li>
                    <li>Karya akan dikirim setelah pembayaran dikonfirmasi</li>
                </ol>
            </div>
            
            <div style="margin-top: 40px; display: flex; gap: 15px; justify-content: center;">
                <a href="riwayat_transaksi.jsp" class="btn btn-primary">
                    <i class="fas fa-history"></i> Lihat Riwayat Transaksi
                </a>
                <a href="index.jsp" class="btn btn-secondary">
                    <i class="fas fa-shopping-cart"></i> Lanjutkan Belanja
                </a>
            </div>
            
            <p style="margin-top: 30px; color: #999; font-size: 14px;">
                <i class="fas fa-envelope"></i> Notifikasi akan dikirim ke email Anda. 
                Hubungi <a href="mailto:admin@galeriseni.com">admin@galeriseni.com</a> untuk bantuan.
            </p>
        </div>
    </div>
</body>
</html>