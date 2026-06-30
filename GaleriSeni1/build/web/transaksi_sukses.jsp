<%-- 
    Document   : transaksi_sukses
    Created on : Dec 17, 2025, 3:07:46 PM
    Author     : Hafirah
--%>

<%-- File: transaksi_sukses.jsp --%>
<%
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Transaksi Sukses - Galeri Seni</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Transaksi Sukses</h1>
            </div>
            <div class="nav-links">
                <a href="gallery.jsp"><i class="fas fa-images"></i> Galeri</a>
                <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
            </div>
        </nav>

        <div class="card" style="text-align: center; padding: 60px 20px;">
            <div style="margin-bottom: 30px;">
                <i class="fas fa-check-circle" style="font-size: 80px; color: #78e08f; animation: bounce 1s ease infinite alternate;"></i>
                
                <h2 style="color: #5d4a9c; margin: 20px 0;">Transaksi Berhasil!</h2>
                <p style="color: #5d4a9c; max-width: 600px; margin: 0 auto 30px; font-size: 18px;">
                    Terima kasih telah membeli karya seni di Galeri Seni Modern. Transaksi Anda sedang diproses.
                </p>
            </div>
            
            <div style="background-color: rgba(156, 136, 255, 0.1); padding: 30px; border-radius: 20px; max-width: 500px; margin: 0 auto 30px;">
                <h3 style="color: #5d4a9c; margin-bottom: 20px;">Instruksi Pembayaran</h3>
                <div style="text-align: left; margin-bottom: 20px;">
                    <p><strong>1.</strong> Selesaikan pembayaran dalam waktu 24 jam</p>
                    <p><strong>2.</strong> Hubungi admin untuk konfirmasi pembayaran</p>
                    <p><strong>3.</strong> Karya akan dikirim setelah pembayaran dikonfirmasi</p>
                </div>
                
                <div style="display: flex; gap: 20px; justify-content: center; margin-top: 20px;">
                    <a href="gallery.jsp" class="btn btn-primary">
                        <i class="fas fa-shopping-cart"></i> Beli Karya Lain
                    </a>
                    <a href="index.jsp" class="btn btn-secondary">
                        <i class="fas fa-home"></i> Kembali ke Home
                    </a>
                </div>
            </div>
            
            <p style="color: #5d4a9c; opacity: 0.7;">
                <i class="fas fa-info-circle"></i> 
                Untuk pertanyaan, hubungi: admin@galeri.com
            </p>
        </div>
    </div>
    
    <style>
        @keyframes bounce {
            from { transform: translateY(0); }
            to { transform: translateY(-20px); }
        }
    </style>
</body>
</html>
