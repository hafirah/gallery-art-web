<%@page import="java.sql.*, java.io.*"%>
<%@page import="com.oreilly.servlet.MultipartRequest"%>
<%
    // Cek session
    if (session.getAttribute("role") == null || !session.getAttribute("role").equals("seniman")) {
        response.sendRedirect("login.jsp?role=seniman");
        return;
    }
    
    int senimanId = (Integer) session.getAttribute("user_id");
    
    // Setup upload path
    String uploadPath = application.getRealPath("/") + "uploads";
    File uploadDir = new File(uploadPath);
    if (!uploadDir.exists()) {
        uploadDir.mkdirs();
    }
    
    try {
        // Upload dengan COS
        MultipartRequest m = new MultipartRequest(
            request, 
            uploadPath, 
            2 * 1024 * 1024, // 2MB max
            "UTF-8"
        );
        
        // Get form data
        String judul = m.getParameter("judul");
        String deskripsi = m.getParameter("deskripsi");
        String kategori = m.getParameter("kategori");
        double harga = Double.parseDouble(m.getParameter("harga"));
        String fileName = m.getFilesystemName("gambar");
        
        if (fileName == null) {
            out.println("Error: Tidak ada file gambar");
            return;
        }
        
        // Rename file
        String ext = fileName.substring(fileName.lastIndexOf("."));
        String newFileName = "art_" + System.currentTimeMillis() + "_" + senimanId + ext;
        
        File oldFile = new File(uploadPath + File.separator + fileName);
        File newFile = new File(uploadPath + File.separator + newFileName);
        oldFile.renameTo(newFile);
        
        // Save to database
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
        
        String sql = "INSERT INTO karya_seni (seniman_id, judul, deskripsi, kategori, harga, gambar, status) " +
                    "VALUES (?, ?, ?, ?, ?, ?, 'pending')";
        
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, senimanId);
        ps.setString(2, judul);
        ps.setString(3, deskripsi);
        ps.setString(4, kategori);
        ps.setDouble(5, harga);
        ps.setString(6, "uploads/" + newFileName);
        
        ps.executeUpdate();
        ps.close();
        con.close();
        
        // Redirect ke dashboard
        response.sendRedirect("seniman_dashboard.jsp?success=upload");
        
    } catch (Exception e) {
        // Error page
        out.println("<html><head><title>Error</title><link rel='stylesheet' href='style.css'></head><body>");
        out.println("<div class='container'><div class='card'>");
        out.println("<h3 class='text-danger'><i class='fas fa-exclamation-triangle'></i> Error Upload</h3>");
        out.println("<p><strong>Pesan Error:</strong> " + e.getMessage() + "</p>");
        out.println("<p>Pastikan:</p>");
        out.println("<ul>");
        out.println("<li>File gambar tidak lebih dari 2MB</li>");
        out.println("<li>Format file JPG, PNG, atau GIF</li>");
        out.println("<li>Semua field diisi dengan benar</li>");
        out.println("</ul>");
        out.println("<a href='upload_karya.jsp' class='btn btn-primary'>Kembali ke Form Upload</a>");
        out.println("</div></div></body></html>");
    }
%>