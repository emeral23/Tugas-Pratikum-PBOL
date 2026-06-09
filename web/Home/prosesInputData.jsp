<%@ page import="java.sql.*" %>
<%@ include file="../db/koneksi.jsp" %>

<%
    String id = request.getParameter("id_pelanggan");
    String nama = request.getParameter("nama");
    String alamat = request.getParameter("alamat");
    String nohp = request.getParameter("nohp");

    if (conn != null) {
        try {
            String sql = "INSERT INTO pelanggan (id_pelanggan, nama, alamat, nohp) VALUES (?, ?, ?, ?)";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, id);
            ps.setString(2, nama);
            ps.setString(3, alamat);
            ps.setString(4, nohp);
            
            int hasil = ps.executeUpdate();
            if (hasil > 0) {
                response.sendRedirect("tampilDataPelanggan.jsp");
            } else {
                out.println("Gagal menyimpan data.");
            }
        } catch (SQLException e) {
            out.println("Error: " + e.getMessage());
        }
    }
%>