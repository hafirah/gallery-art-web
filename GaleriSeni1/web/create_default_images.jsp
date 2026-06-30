<%-- File: create_default_image.jsp --%>
<%@page import="java.awt.*, java.awt.image.*, javax.imageio.*, java.io.*"%>
<%
    // Buat gambar default sederhana
    int width = 400;
    int height = 300;
    
    BufferedImage image = new BufferedImage(width, height, BufferedImage.TYPE_INT_RGB);
    Graphics2D g2d = image.createGraphics();
    
    // Background gradient (ungu pastel)
    GradientPaint gradient = new GradientPaint(0, 0, new Color(156, 136, 255), 
                                               width, height, new Color(225, 176, 255));
    g2d.setPaint(gradient);
    g2d.fillRect(0, 0, width, height);
    
    // Gambar palet seni
    g2d.setColor(new Color(92, 74, 156)); // Ungu tua
    g2d.setStroke(new BasicStroke(3));
    
    // Gambar palet
    g2d.fillOval(150, 100, 100, 100); // Palet
    g2d.setColor(Color.WHITE);
    g2d.fillOval(170, 120, 60, 60);   // Tengah palet
    
    // Gambar kuas
    g2d.setColor(new Color(139, 0, 139)); // Ungu gelap
    g2d.fillRect(250, 150, 80, 10);       // Kuas
    g2d.fillRect(325, 145, 5, 20);        // Pegangan
    
    // Text
    g2d.setColor(Color.WHITE);
    g2d.setFont(new Font("Arial", Font.BOLD, 24));
    g2d.drawString("GALERI SENI", 120, 250);
    
    g2d.dispose();
    
    // Simpan ke file
    String path = application.getRealPath("/") + "uploads/default_art.jpg";
    File output = new File(path);
    ImageIO.write(image, "jpg", output);
    
    out.println("Gambar default berhasil dibuat di: " + path);
%>