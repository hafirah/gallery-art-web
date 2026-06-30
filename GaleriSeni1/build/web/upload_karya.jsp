<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Upload Karya Seni</title>
    <link rel="stylesheet" href="style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .preview-container {
            text-align: center;
            margin: 20px 0;
        }
        .preview-img {
            max-width: 300px;
            max-height: 300px;
            border-radius: 10px;
            border: 2px dashed #9c88ff;
        }
    </style>
</head>
<body>
    <%
        // Cek session
        if (session.getAttribute("role") == null || !session.getAttribute("role").equals("seniman")) {
            response.sendRedirect("login.jsp?role=seniman");
            return;
        }
    %>
    
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette"></i>
                <h1>Upload Karya Seni</h1>
            </div>
            <div class="nav-links">
                <div class="nav-links">
    <a href="index.jsp"><i class="fas fa-home"></i> Home</a> <!-- TAMBAH INI -->
    <a href="seniman_dashboard.jsp"><i class="fas fa-arrow-left"></i> Kembali</a>
    <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
</div>
            </div>
        </nav>

        <div class="card">
            <h3><i class="fas fa-upload"></i> Upload Karya Baru</h3>
            
            <!-- FORM ACTION ke "upload_action.jsp" -->
            <form action="upload_action.jsp" method="post" enctype="multipart/form-data" id="uploadForm">
                <div class="form-group">
                    <label><i class="fas fa-heading"></i> Judul Karya</label>
                    <input type="text" name="judul" class="form-control" required placeholder="Contoh: Lukisan Sunset">
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-align-left"></i> Deskripsi</label>
                    <textarea name="deskripsi" class="form-control" rows="4" required placeholder="Deskripsikan karya Anda..."></textarea>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-tag"></i> Kategori</label>
                    <select name="kategori" class="form-control" required>
                        <option value="">Pilih Kategori</option>
                        <option value="Lukisan">Lukisan</option>
                        <option value="Patung">Patung</option>
                        <option value="Fotografi">Fotografi</option>
                        <option value="Digital Art">Digital Art</option>
                        <option value="Sketsa">Sketsa</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-money-bill-wave"></i> Harga (Rp)</label>
                    <input type="number" name="harga" class="form-control" min="1000" step="1000" required placeholder="500000">
                </div>
                
                <div class="form-group">
                    <label><i class="fas fa-image"></i> Gambar Karya</label>
                    <input type="file" name="gambar" class="form-control" accept="image/*" required onchange="previewImage(this)">
                    
                    <div class="preview-container">
                        <img id="preview" class="preview-img" style="display: none;">
                    </div>
                    <small>Format: JPG, PNG, GIF (max 2MB)</small>
                </div>
                
                <div style="margin-top: 30px;">
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-upload"></i> Upload Karya
                    </button>
                    <a href="seniman_dashboard.jsp" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Batal
                    </a>
                </div>
            </form>
        </div>
    </div>

    <script>
        function previewImage(input) {
            var preview = document.getElementById('preview');
            var file = input.files[0];
            
            if (file) {
                var reader = new FileReader();
                reader.onload = function(e) {
                    preview.src = e.target.result;
                    preview.style.display = 'block';
                }
                reader.readAsDataURL(file);
            } else {
                preview.style.display = 'none';
            }
        }
    </script>
</body>
</html>