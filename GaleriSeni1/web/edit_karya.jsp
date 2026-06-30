<%@page import="java.sql.*"%>
<%
    // Cek session login
    if (session.getAttribute("role") == null || !session.getAttribute("role").equals("seniman")) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    int senimanId = (Integer) session.getAttribute("user_id");
    int karyaId = 0;
    String judul = "", deskripsi = "", kategori = "";
    double harga = 0;
    String gambar = "";
    
    // Ambil data karya yang akan diedit
    if (request.getParameter("id") != null) {
        karyaId = Integer.parseInt(request.getParameter("id"));
        
        Connection con = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
            
            // Cek apakah karya milik seniman ini
            String sql = "SELECT * FROM karya_seni WHERE id=? AND seniman_id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setInt(1, karyaId);
            pstmt.setInt(2, senimanId);
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                judul = rs.getString("judul");
                deskripsi = rs.getString("deskripsi");
                kategori = rs.getString("kategori");
                harga = rs.getDouble("harga");
                gambar = rs.getString("gambar");
            } else {
                response.sendRedirect("seniman_dashboard.jsp?error=notfound");
                return;
            }
        } catch(Exception e) {
            e.printStackTrace();
        } finally {
            if (rs != null) try { rs.close(); } catch(Exception e) {}
            if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
            if (con != null) try { con.close(); } catch(Exception e) {}
        }
    }
    
    // Proses update
    if ("POST".equals(request.getMethod())) {
        String newJudul = request.getParameter("judul");
        String newDeskripsi = request.getParameter("deskripsi");
        String newKategori = request.getParameter("kategori");
        String newHarga = request.getParameter("harga");
        
        Connection con = null;
        PreparedStatement pstmt = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
            
            String sql = "UPDATE karya_seni SET judul=?, deskripsi=?, kategori=?, harga=? WHERE id=? AND seniman_id=?";
            pstmt = con.prepareStatement(sql);
            pstmt.setString(1, newJudul);
            pstmt.setString(2, newDeskripsi);
            pstmt.setString(3, newKategori);
            pstmt.setDouble(4, Double.parseDouble(newHarga));
            pstmt.setInt(5, karyaId);
            pstmt.setInt(6, senimanId);
            
            int result = pstmt.executeUpdate();
            
            if (result > 0) {
                response.sendRedirect("seniman_dashboard.jsp?success=update");
            } else {
                response.sendRedirect("seniman_dashboard.jsp?error=updatefailed");
            }
            
        } catch(Exception e) {
            e.printStackTrace();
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
    <title>Edit Karya - Galeri Seni</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .edit-container {
            max-width: 800px;
            margin: 30px auto;
            padding: 30px;
            background: white;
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
        input, textarea, select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
            box-sizing: border-box;
        }
        textarea {
            height: 150px;
            resize: vertical;
        }
        .btn-group {
            display: flex;
            gap: 10px;
            margin-top: 30px;
        }
        .btn {
            padding: 12px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            flex: 1;
            text-align: center;
            text-decoration: none;
        }
        .btn-primary {
            background: #3498db;
            color: white;
        }
        .btn-secondary {
            background: #95a5a6;
            color: white;
        }
        .btn-danger {
            background: #e74c3c;
            color: white;
        }
        .current-image {
            margin: 15px 0;
            text-align: center;
        }
        .current-image img {
            max-width: 300px;
            max-height: 200px;
            border-radius: 8px;
            border: 2px solid #eee;
        }
    </style>
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette" style="color: #9c88ff; font-size: 28px;"></i>
                <h1>Edit Karya Seni</h1>
            </div>
            <div class="nav-links">
                <a href="seniman_dashboard.jsp"><i class="fas fa-arrow-left"></i> Kembali ke Dashboard</a>
            </div>
        </nav>
        
        <div class="edit-container">
            <h2><i class="fas fa-edit"></i> Edit Karya: <%= judul %></h2>
            
            <% if (gambar != null && !gambar.isEmpty()) { %>
            <div class="current-image">
                <p><strong>Gambar Saat Ini:</strong></p>
                <img src="<%= gambar %>" 
                     alt="<%= judul %>"
                     onerror="this.src='https://via.placeholder.com/300x200/9c88ff/ffffff?text=<%= java.net.URLEncoder.encode(judul, "UTF-8") %>'">
                <p style="color: #666; font-size: 14px; margin-top: 5px;">
                    <i class="fas fa-info-circle"></i> 
                    Untuk mengganti gambar, upload file baru dengan nama: <strong><%= karyaId %>_<%= judul.replaceAll("[^a-zA-Z0-9]", "_") %>.jpg</strong> di folder uploads
                </p>
            </div>
            <% } %>
            
            <form method="POST">
                <div class="form-group">
                    <label for="judul">Judul Karya:</label>
                    <input type="text" id="judul" name="judul" value="<%= judul %>" required>
                </div>
                
                <div class="form-group">
                    <label for="kategori">Kategori:</label>
                    <select id="kategori" name="kategori" required>
                        <option value="Lukisan" <%= kategori.equals("Lukisan") ? "selected" : "" %>>Lukisan</option>
                        <option value="Digital Art" <%= kategori.equals("Digital Art") ? "selected" : "" %>>Digital Art</option>
                        <option value="Sketsa" <%= kategori.equals("Sketsa") ? "selected" : "" %>>Sketsa</option>
                        <option value="Patung" <%= kategori.equals("Patung") ? "selected" : "" %>>Patung</option>
                        <option value="Fotografi" <%= kategori.equals("Fotografi") ? "selected" : "" %>>Fotografi</option>
                        <option value="Lainnya" <%= kategori.equals("Lainnya") ? "selected" : "" %>>Lainnya</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="harga">Harga (Rp):</label>
                    <input type="number" id="harga" name="harga" value="<%= (int)harga %>" min="0" required>
                </div>
                
                <div class="form-group">
                    <label for="deskripsi">Deskripsi:</label>
                    <textarea id="deskripsi" name="deskripsi" required><%= deskripsi %></textarea>
                </div>
                
                <div class="btn-group">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-save"></i> Simpan Perubahan
                    </button>
                    <a href="seniman_dashboard.jsp" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Batal
                    </a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>