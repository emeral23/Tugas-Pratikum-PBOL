<%@ page import="java.sql.*" %>
<%@ include file="../db/koneksi.jsp" %>
<%
    // Mengambil data dari form register.jsp
    String user = request.getParameter("username");
    String pass = request.getParameter("password");
    String konfirmasiPass = request.getParameter("konfirmasi_password");
    String alamat = request.getParameter("alamat");
    String nohp = request.getParameter("nohp");

    // Validasi input
    if (user == null || pass == null || !pass.equals(konfirmasiPass) || alamat == null || nohp == null) {
        out.println("<script>alert('Data tidak valid atau konfirmasi password tidak cocok!'); window.location='register.jsp';</script>");
    } else {
        if (conn != null) {
            PreparedStatement psCek = null;
            PreparedStatement psUser = null;
            PreparedStatement psPelanggan = null;
            Statement stId = null;
            ResultSet rsCek = null;
            ResultSet rsId = null;

            try {
                // 1. Cek apakah username sudah dipakai di tabel users
                String cekSql = "SELECT * FROM users WHERE username = ?";
                psCek = conn.prepareStatement(cekSql);
                psCek.setString(1, user);
                rsCek = psCek.executeQuery();

                if (rsCek.next()) {
                    out.println("<script>alert('Username sudah digunakan! Silahkan cari yang lain.'); window.location='register.jsp';</script>");
                } else {
                    // 2. Generate ID Pelanggan otomatis berdasarkan angka (jumlah data pelanggan saat ini + 1)
                    int idOtomatis = 1;
                    String sqlHitung = "SELECT COUNT(*) FROM pelanggan";
                    stId = conn.createStatement();
                    rsId = stId.executeQuery(sqlHitung);
                    if (rsId.next()) {
                        idOtomatis = rsId.getInt(1) + 1;
                    }
                    String idPelangganBaru = String.valueOf(idOtomatis);

                    // 3. Insert ke tabel users untuk kebutuhan login
                    String insertUserSql = "INSERT INTO users (username, password) VALUES (?, ?)";
                    psUser = conn.prepareStatement(insertUserSql);
                    psUser.setString(1, user);
                    psUser.setString(2, pass);

                    int hasilUser = psUser.executeUpdate();

                    // 4. Jika sukses insert ke users, langsung masukkan data lengkap ke tabel pelanggan
                    if (hasilUser > 0) {
                        String insertPelangganSql = "INSERT INTO pelanggan (id_pelanggan, nama, alamat, nohp) VALUES (?, ?, ?, ?)";
                        psPelanggan = conn.prepareStatement(insertPelangganSql);
                        psPelanggan.setString(1, idPelangganBaru); // ID berupa angka otomatis
                        psPelanggan.setString(2, user);            // Nama disamakan dengan username
                        psPelanggan.setString(3, alamat);          // Alamat dari inputan register
                        psPelanggan.setString(4, nohp);            // No HP dari inputan register
                        
                        psPelanggan.executeUpdate();

                        out.println("<script>alert('Register berhasil! ID Pelanggan lu: " + idPelangganBaru + ". Silahkan login.'); window.location='login.jsp';</script>");
                    } else {
                        out.println("<script>alert('Gagal melakukan register.'); window.location='register.jsp';</script>");
                    }
                }
            } catch (SQLException e) {
                out.println("Error Database: " + e.getMessage());
            } finally {
                // Menutup koneksi & statement biar bersih
                if (rsCek != null) try { rsCek.close(); } catch (SQLException ignore) {}
                if (rsId != null) try { rsId.close(); } catch (SQLException ignore) {}
                if (stId != null) try { stId.close(); } catch (SQLException ignore) {}
                if (psCek != null) try { psCek.close(); } catch (SQLException ignore) {}
                if (psUser != null) try { psUser.close(); } catch (SQLException ignore) {}
                if (psPelanggan != null) try { psPelanggan.close(); } catch (SQLException ignore) {}
                if (conn != null) try { conn.close(); } catch (SQLException ignore) {}
            }
        } else {
            out.println("Koneksi gagal! Periksa kembali file db/koneksi.jsp lu.");
        }
    }
%>