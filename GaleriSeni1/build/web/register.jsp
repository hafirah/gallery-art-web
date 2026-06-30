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
        }
    }
    
    String message = "";
    String messageType = "";
    
    // Proses Register
    if ("POST".equalsIgnoreCase(request.getMethod())) {
        String nama = request.getParameter("nama");
        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirm_password");
        String role = request.getParameter("role");
        
        // Validasi
        if (nama == null || nama.trim().isEmpty()) {
            message = "Nama harus diisi!";
            messageType = "error";
        } else if (username == null || username.trim().isEmpty()) {
            message = "Username harus diisi!";
            messageType = "error";
        } else if (email == null || email.trim().isEmpty()) {
            message = "Email harus diisi!";
            messageType = "error";
        } else if (password == null || password.trim().isEmpty()) {
            message = "Password harus diisi!";
            messageType = "error";
        } else if (!password.equals(confirmPassword)) {
            message = "Password dan Konfirmasi Password tidak cocok!";
            messageType = "error";
        } else if (role == null || role.trim().isEmpty()) {
            message = "Pilih role!";
            messageType = "error";
        } else {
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
                
                // Cek username & email sudah terdaftar
                String checkSql = "SELECT id FROM users WHERE username = ? OR email = ?";
                pstmt = conn.prepareStatement(checkSql);
                pstmt.setString(1, username);
                pstmt.setString(2, email);
                rs = pstmt.executeQuery();
                
                if (rs.next()) {
                    message = "Username atau Email sudah terdaftar!";
                    messageType = "error";
                } else {
                    rs.close();
                    pstmt.close();
                    
                    // Insert user baru
                    String insertSql = "INSERT INTO users (nama_lengkap, username, email, password, role, tanggal_daftar) " +
                                     "VALUES (?, ?, ?, ?, ?, NOW())";
                    
                    pstmt = conn.prepareStatement(insertSql, Statement.RETURN_GENERATED_KEYS);
                    pstmt.setString(1, nama.trim());
                    pstmt.setString(2, username.trim());
                    pstmt.setString(3, email.trim());
                    pstmt.setString(4, password);
                    pstmt.setString(5, role);
                    
                    int result = pstmt.executeUpdate();
                    
                    if (result > 0) {
                        ResultSet generatedKeys = pstmt.getGeneratedKeys();
                        if (generatedKeys.next()) {
                            int userId = generatedKeys.getInt(1);
                            
                            // Set session
                            session.setAttribute("user_id", userId);
                            session.setAttribute("nama_lengkap", nama.trim());
                            session.setAttribute("username", username.trim());
                            session.setAttribute("email", email.trim());
                            session.setAttribute("role", role);
                            
                            // REDIRECT KE DASHBOARD YANG SESUAI
                            if ("seniman".equals(role)) {
                                response.sendRedirect("seniman_dashboard.jsp");
                            } else if ("visitor".equals(role)) {
                                response.sendRedirect("index.jsp");
                            }
                            return;
                        }
                    } else {
                        message = "Gagal mendaftar! Silakan coba lagi.";
                        messageType = "error";
                    }
                }
                
            } catch (Exception e) {
                message = "Error: " + e.getMessage();
                messageType = "error";
                e.printStackTrace();
            } finally {
                // CORRECT FINALLY BLOCK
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
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register - Galeri Seni</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #9c88ff 0%, #8c7ae6 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        .register-container {
            background: white;
            border-radius: 15px;
            box-shadow: 0 15px 35px rgba(0,0,0,0.2);
            width: 100%;
            max-width: 500px;
            overflow: hidden;
        }
        
        .register-header {
            background: #9c88ff;
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .register-header h1 {
            font-size: 28px;
            margin-bottom: 10px;
        }
        
        .register-body {
            padding: 30px;
        }
        
        .message {
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }
        
        .success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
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
        
        .required:after {
            content: " *";
            color: #e74c3c;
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
        
        .role-options {
            display: flex;
            gap: 15px;
            margin-top: 10px;
        }
        
        .role-option {
            flex: 1;
            text-align: center;
            padding: 15px;
            border: 2px solid #ddd;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s;
        }
        
        .role-option.selected {
            border-color: #9c88ff;
            background: #f5f3ff;
        }
        
        .role-option input[type="radio"] {
            display: none;
        }
        
        .btn-register {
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
        
        .btn-register:hover {
            background: #8c7ae6;
        }
        
        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #666;
        }
        
        .login-link a {
            color: #9c88ff;
            text-decoration: none;
            font-weight: 600;
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body>
    <div class="register-container">
        <div class="register-header">
            <h1><i class="fas fa-user-plus"></i> Daftar Akun Baru</h1>
            <p>Bergabung dengan Galeri Seni Digital</p>
        </div>
        
        <div class="register-body">
            <% if (!message.isEmpty()) { %>
                <div class="message <%= messageType %>">
                    <i class="fas fa-<%= "success".equals(messageType) ? "check-circle" : "exclamation-triangle" %>"></i>
                    <%= message %>
                </div>
            <% } %>
            
            <form method="POST" id="registerForm">
                <div class="form-group">
                    <label for="nama" class="required">Nama Lengkap</label>
                    <input type="text" id="nama" name="nama" 
                           placeholder="Masukkan nama lengkap" required>
                </div>
                
                <div class="form-group">
                    <label for="username" class="required">Username</label>
                    <input type="text" id="username" name="username" 
                           placeholder="Masukkan username (untuk login)" required>
                </div>
                
                <div class="form-group">
                    <label for="email" class="required">Email</label>
                    <input type="email" id="email" name="email" 
                           placeholder="contoh@email.com" required>
                </div>
                
                <div class="form-group">
                    <label for="password" class="required">Password</label>
                    <input type="password" id="password" name="password" 
                           placeholder="Minimal 6 karakter" required>
                </div>
                
                <div class="form-group">
                    <label for="confirm_password" class="required">Konfirmasi Password</label>
                    <input type="password" id="confirm_password" name="confirm_password" 
                           placeholder="Ulangi password" required>
                </div>
                
                <div class="form-group">
                    <label class="required">Daftar Sebagai</label>
                    <div class="role-options">
                        <label class="role-option selected" id="visitorOption">
                            <i class="fas fa-eye"></i>
                            <div><strong>Visitor</strong></div>
                            <div style="font-size: 14px;">Lihat & beli karya seni</div>
                            <input type="radio" name="role" value="visitor" checked>
                        </label>
                        
                        <label class="role-option" id="senimanOption">
                            <i class="fas fa-paint-brush"></i>
                            <div><strong>Seniman</strong></div>
                            <div style="font-size: 14px;">Upload karya seni</div>
                            <input type="radio" name="role" value="seniman">
                        </label>
                    </div>
                </div>
                
                <button type="submit" class="btn-register">
                    <i class="fas fa-user-plus"></i> Daftar Sekarang
                </button>
                
                <div class="login-link">
                    Sudah punya akun? <a href="login.jsp">Login di sini</a>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // Role selection
        const visitorOption = document.getElementById('visitorOption');
        const senimanOption = document.getElementById('senimanOption');
        
        visitorOption.addEventListener('click', function() {
            visitorOption.classList.add('selected');
            senimanOption.classList.remove('selected');
            document.querySelector('input[value="visitor"]').checked = true;
        });
        
        senimanOption.addEventListener('click', function() {
            senimanOption.classList.add('selected');
            visitorOption.classList.remove('selected');
            document.querySelector('input[value="seniman"]').checked = true;
        });
        
        // Form validation
        document.getElementById('registerForm').onsubmit = function(e) {
            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirm_password').value;
            const username = document.getElementById('username').value;
            
            if (username.length < 3) {
                e.preventDefault();
                alert('Username minimal 3 karakter!');
                return false;
            }
            
            if (password.length < 6) {
                e.preventDefault();
                alert('Password minimal 6 karakter!');
                return false;
            }
            
            if (password !== confirmPassword) {
                e.preventDefault();
                alert('Password tidak cocok!');
                return false;
            }
            
            return true;
        };
    </script>
</body>
</html>