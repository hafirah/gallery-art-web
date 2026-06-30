<%@page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Galeri Seni</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <nav class="navbar">
            <div class="logo">
                <i class="fas fa-palette"></i>
                <h1>Galeri Seni</h1>
            </div>
            <div class="nav-links">
    <a href="index.jsp"><i class="fas fa-home"></i> Home</a> <!-- TAMBAH INI -->
    <a href="gallery.jsp" class="active"><i class="fas fa-images"></i> Gallery</a>
    <% if (session.getAttribute("user_id") != null) { %>
        <a href="<%= session.getAttribute("role").equals("admin") ? "admin_dashboard.jsp" : "seniman_dashboard.jsp" %>">
            <i class="fas fa-tachometer-alt"></i> Dashboard
        </a>
        <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
    <% } else { %>
        <a href="login.jsp"><i class="fas fa-sign-in-alt"></i> Login</a>
    <% } %>
</div>
                <% if (session.getAttribute("user_id") != null) { %>
                    <a href="<%= session.getAttribute("role").equals("admin") ? "admin_dashboard.jsp" : "seniman_dashboard.jsp" %>">
                        Dashboard
                    </a>
                    <a href="logout.jsp">Logout</a>
                <% } else { %>
                    <a href="login.jsp">Login</a>
                <% } %>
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
                
               
// Di gallery.jsp, cari query untuk menampilkan semua karya
String sql = "SELECT k.*, u.nama_lengkap as seniman FROM karya_seni k " +
           "JOIN users u ON k.seniman_id = u.id " +
           "WHERE k.status='disetujui' AND k.deleted = 0 " +  // TAMBAH INI
           "ORDER BY k.tanggal_upload DESC";
%>
        <div class="card">
            <h3>Karya Seni</h3>
            <div class="gallery">
                <% while (rs.next()) { %>
                <div class="artwork-card">
                    <img src="<%= rs.getString("gambar") %>" 
                         alt="<%= rs.getString("judul") %>"
                         class="artwork-img"
                         onerror="this.src='https://via.placeholder.com/400x300/9c88ff/ffffff?text=<%= java.net.URLEncoder.encode(rs.getString("judul"), "UTF-8") %>'">
                    <div class="artwork-info">
                        <h4><%= rs.getString("judul") %></h4>
                        <p><%= rs.getString("seniman") %></p>
                        <p>Rp <%= String.format("%,.0f", rs.getDouble("harga")) %></p>
                        <a href="detail_karya.jsp?id=<%= rs.getInt("id") %>" class="btn">Detail</a>
                    </div>
                </div>
                <% } %>
            </div>
        </div>
        
        <%
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            } finally {
                if (rs != null) rs.close();
                if (stmt != null) stmt.close();
                if (con != null) con.close();
            }
        %>
    </div>
</body>
</html>