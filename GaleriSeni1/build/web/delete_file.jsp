<%@ page import="java.io.*" %>
<%
String filename = request.getParameter("file");
if (filename != null && !filename.isEmpty()) {
    String uploadPath = getServletContext().getRealPath("") + "uploads";
    
    // Hapus file utama
    File file = new File(uploadPath + File.separator + filename);
    if (file.exists()) file.delete();
    
    // Hapus metadata jika ada
    File metaFile = new File(uploadPath + File.separator + filename + ".txt");
    if (metaFile.exists()) metaFile.delete();
    
    response.sendRedirect("admin_dashboard.jsp?msg=deleted");
}
%>