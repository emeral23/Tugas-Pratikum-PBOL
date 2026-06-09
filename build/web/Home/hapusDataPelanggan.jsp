<%@ page import="java.sql.*" %>
<%@ include file="../db/koneksi.jsp" %>

<%
    // Mengambil parameter ID dari URL (?id=...)
    String id = request.getParameter("id");

    if (id != null && !id.trim().isEmpty()) {
        if (conn != null) {
            PreparedStatement ps = null;
            try {
                // Query SQL untuk menghapus data secara permanen dari database
                // Pastikan nama kolom 'id_pelanggan' di bawah ini sama persis dengan yang ada di struktur tabel MySQL lu
                String sql = "DELETE FROM pelanggan WHERE id_pelanggan = ?";
                ps = conn.prepareStatement(sql);
                ps.setString(1, id);
                
                int hasil = ps.executeUpdate();
                
                if (hasil > 0) {
                    // Jika berhasil terhapus di database, langsung balik ke halaman tampil data
                    response.sendRedirect("tampilDataPelanggan.jsp");
                } else {
                    out.println("<script>alert('Gagal menghapus! Data tidak ditemukan di database.'); window.location='tampilDataPelanggan.jsp';</script>");
                }
            } catch (SQLException e) {
                out.println("Error database: " + e.getMessage());
            } finally {
                // Menutup statement agar database memproses perubahan dengan bersih
                if (ps != null) try { ps.close(); } catch (SQLException ignore) {}
                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
            }
        } else {
            out.println("Koneksi ke database gagal! Periksa file db/koneksi.jsp lu.");
        }
    } else {
        out.println("<script>alert('ID Pelanggan tidak valid!'); window.location='tampilDataPelanggan.jsp';</script>");
    }
%>