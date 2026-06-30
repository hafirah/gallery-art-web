<%@page import="java.sql.*"%>
<%
    if (session.getAttribute("user_id") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    int userId = (Integer) session.getAttribute("user_id");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Riwayat Transaksi</title>
    <!-- Style sama seperti dashboard -->
</head>
<body>
    <!-- Navigasi -->
    
    <div class="card">
        <h3><i class="fas fa-history"></i> Riwayat Transaksi Saya</h3>
        
        <table style="width: 100%; border-collapse: collapse;">
            <thead>
                <tr style="background: #f8f9fa;">
                    <th style="padding: 15px; text-align: left;">Kode</th>
                    <th style="padding: 15px; text-align: left;">Karya</th>
                    <th style="padding: 15px; text-align: left;">Jumlah</th>
                    <th style="padding: 15px; text-align: left;">Status</th>
                    <th style="padding: 15px; text-align: left;">Tanggal</th>
                    <th style="padding: 15px; text-align: left;">Aksi</th>
                </tr>
            </thead>
            <tbody>
                <%
                Connection con = null;
                PreparedStatement pstmt = null;
                ResultSet rs = null;
                
                try {
                    Class.forName("com.mysql.jdbc.Driver");
                    con = DriverManager.getConnection("jdbc:mysql://localhost:3306/galeri_seni", "root", "");
                    
                    String sql = "SELECT t.*, k.judul, k.gambar " +
                                "FROM transaksi t " +
                                "JOIN karya_seni k ON t.karya_id = k.id " +
                                "WHERE t.pembeli_id = ? " +
                                "ORDER BY t.tanggal_transaksi DESC";
                    
                    pstmt = con.prepareStatement(sql);
                    pstmt.setInt(1, userId);
                    rs = pstmt.executeQuery();
                    
                    while (rs.next()) {
                %>
                <tr style="border-bottom: 1px solid #eee;">
                    <td style="padding: 15px;">TRX-<%= rs.getInt("id") %></td>
                    <td style="padding: 15px;">
                        <div style="display: flex; align-items: center; gap: 10px;">
                            <img src="<%= rs.getString("gambar") %>" width="50" height="50" style="object-fit: cover; border-radius: 5px;">
                            <span><%= rs.getString("judul") %></span>
                        </div>
                    </td>
                    <td style="padding: 15px;">Rp <%= String.format("%,.0f", rs.getDouble("jumlah")) %></td>
                    <td style="padding: 15px;">
                        <span class="status status-<%= rs.getString("status_pembayaran") %>">
                            <%= rs.getString("status_pembayaran") %>
                        </span>
                    </td>
                    <td style="padding: 15px;">
                        <%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(rs.getTimestamp("tanggal_transaksi")) %>
                    </td>
                    <td style="padding: 15px;">
                        <% if (rs.getString("status_pembayaran").equals("pending")) { %>
                        <a href="upload_bukti.jsp?transaksi_id=<%= rs.getInt("id") %>" 
                           class="btn btn-warning" style="padding: 5px 10px; font-size: 12px;">
                           <i class="fas fa-upload"></i> Upload Bukti
                        </a>
                        <% } %>
                        <a href="detail_transaksi.jsp?id=<%= rs.getInt("id") %>" 
                           class="btn btn-secondary" style="padding: 5px 10px; font-size: 12px;">
                           <i class="fas fa-eye"></i> Detail
                        </a>
                    </td>
                </tr>
                <%
                    }
                    
                    if (!rs.isBeforeFirst()) {
                        out.println("<tr><td colspan='6' style='padding: 40px; text-align: center; color: #999;'>Belum ada transaksi</td></tr>");
                    }
                    
                } catch(Exception e) {
                    out.println("<tr><td colspan='6'>Error: " + e.getMessage() + "</td></tr>");
                } finally {
                    if (rs != null) try { rs.close(); } catch(Exception e) {}
                    if (pstmt != null) try { pstmt.close(); } catch(Exception e) {}
                    if (con != null) try { con.close(); } catch(Exception e) {}
                }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>