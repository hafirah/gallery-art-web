<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%
    // Jika sudah login, redirect ke DASHBOARD YANG SESUAI
    if (session.getAttribute("user_id") != null) {
        String role = (String) session.getAttribute("role");
        if ("seniman".equals(role)) {
            response.sendRedirect("seniman_dashboard.jsp");
            return;
        } else if ("visitor".equals(role)) {
            response.sendRedirect("index.jsp");
            return;
        } else if ("admin".equals(role)) {
            response.sendRedirect("admin_dashboard.jsp");
            return;
        }
    }
    
    String message = "";
    
    // Proses Login
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String role = request.getParameter("role");
        
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        
        try {
            Class.forName("com.mysql.jdbc.Driver");
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/galeri_seni", 
                "root", 
                ""
            );
            
            String sql = "SELECT id, nama_lengkap, username, email, role FROM users WHERE (username = ? OR email = ?) AND password = ? AND role = ?";
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            pstmt.setString(2, username);
            pstmt.setString(3, password);
            pstmt.setString(4, role);
            
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                int userId = rs.getInt("id");
                String namaLengkap = rs.getString("nama_lengkap");
                String userUsername = rs.getString("username");
                String userEmail = rs.getString("email");
                String userRole = rs.getString("role");
                
                session.setAttribute("user_id", userId);
                session.setAttribute("nama_lengkap", namaLengkap);
                session.setAttribute("username", userUsername);
                session.setAttribute("email", userEmail);
                session.setAttribute("role", userRole);
                
                // REDIRECT KE DASHBOARD YANG SESUAI
                if ("seniman".equals(userRole)) {
                    response.sendRedirect("seniman_dashboard.jsp");
                } else if ("visitor".equals(userRole)) {
                    response.sendRedirect("index.jsp");
                } else if ("admin".equals(userRole)) {
                    response.sendRedirect("admin_dashboard.jsp");
                }
                return;
            } else {
                message = "Username/Email, password, atau role salah!";
            }
            
        } catch (Exception e) {
            message = "Error: " + e.getMessage();
            e.printStackTrace();
        } finally {
            // CORRECT FINALLY BLOCK SYNTAX
            if (rs != null) {
                try { rs.close(); } catch (Exception e) {}
            }
            if (pstmt != null) {
                try { pstmt.close(); } catch (Exception e) {}
            }
            if (conn != null) {
                try { conn.close(); } catch (Exception e) {}
            }
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Galeri Seni</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .login-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 450px;
            overflow: hidden;
        }
        
        .login-header {
            background: #9c88ff; /* UNGU */
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .login-header h1 {
            font-size: 28px;
            margin-bottom: 10px;
        }
        
        .login-header p {
            opacity: 0.8;
        }
        
        .login-body {
            padding: 30px;
        }
        
        .message {
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .form-group {
            margin-bottom: 20px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }
        
        input, select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s;
        }
        
        input:focus, select:focus {
            outline: none;
            border-color: #9c88ff;
            box-shadow: 0 0 0 3px rgba(156, 136, 255, 0.1);
        }
        
        .btn-login {
            background: #9c88ff;
            color: white;
            border: none;
            padding: 15px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            width: 100%;
            transition: background 0.3s;
        }
        
        .btn-login:hover {
            background: #8c7ae6;
        }
        
        .register-link {
            text-align: center;
            margin-top: 20px;
            color: #666;
        }
        
        .register-link a {
            color: #9c88ff;
            text-decoration: none;
            font-weight: 600;
        }
        
        .register-link a:hover {
            text-decoration: underline;
        }
        
        .role-info {
            display: flex;
            gap: 10px;
            margin-top: 5px;
            flex-wrap: wrap;
        }
        
        .role-tag {
            background: #f0f0f0;
            padding: 5px 10px;
            border-radius: 15px;
            font-size: 12px;
            color: #666;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="login-container">
        <div class="login-header">
            <h1><i class="fas fa-sign-in-alt"></i> Login</h1>
            <p>Masuk ke Galeri Seni Digital</p>
        </div>
        
        <div class="login-body">
            <% if (!message.isEmpty()) { %>
                <div class="message">
                    <i class="fas fa-exclamation-triangle"></i> <%= message %>
                </div>
            <% } %>
            
            <form method="POST">
                <div class="form-group">
                    <label>Username atau Email</label>
                    <input type="text" name="username" placeholder="Masukkan username atau email" required>
                </div>
                
                <div class="form-group">
                    <label>Password</label>
                    <input type="password" name="password" placeholder="Masukkan password" required>
                </div>
                
                <div class="form-group">
                    <label>Login Sebagai</label>
                    <select name="role" required>
                        <option value="">-- Pilih Role --</option>
                        <option value="visitor">Visitor (Pembeli)</option>
                        <option value="seniman">Seniman</option>
                        <option value="admin">Admin</option>
                    </select>
                    <div class="role-info">
                        <span class="role-tag">Visitor: Lihat & beli karya</span>
                        <span class="role-tag">Seniman: Upload karya</span>
                        <span class="role-tag">Admin: Kelola sistem</span>
                    </div>
                </div>
                
                <button type="submit" class="btn-login">
                    <i class="fas fa-sign-in-alt"></i> Login
                </button>
                
                <div class="register-link">
                    Belum punya akun? <a href="register.jsp">Daftar di sini</a>
                </div>
            </form>
        </div>
    </div>
</body>
</html>