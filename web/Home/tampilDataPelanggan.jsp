<%@ page import="java.sql.*" %>
<%@ include file="../db/koneksi.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Data Pelanggan</title>
    <link rel="stylesheet" type="text/css" href="../asset/style.css">
</head>
<body>
    <h2>Daftar Pelanggan</h2>
    <a href="formDataPelanggan.jsp">[+] Tambah Pelanggan</a> | <a href="../login/logout.jsp">Logout</a>
    <br><br>
    <table border="1" cellpadding="5" cellspacing="0">
        <tr bgcolor="#eee">
            <th>ID Pelanggan</th>
            <th>Nama</th>
            <th>Alamat</th>
            <th>No HP</th>
            <th>Aksi</th>
        </tr>
        <%
            if (conn != null) {
                try {
                    String sql = "SELECT * FROM pelanggan";
                    Statement st = conn.createStatement();
                    ResultSet rs = st.executeQuery(sql);
                    while (rs.next()) {
        %>
        <tr>
            <td><%= rs.getString("id_pelanggan") %></td>
            <td><%= rs.getString("nama") %></td>
            <td><%= rs.getString("alamat") %></td>
            <td><%= rs.getString("nohp") %></td>
            <td>
                <a href="hapusDataPelanggan.jsp?id=<%= rs.getString("id_pelanggan") %>" onclick="return confirm('Yakin mau hapus?')">Hapus</a>
            </td>
        </tr>
        <%
                    }
                } catch (SQLException e) {
                    out.println("Error: " + e.getMessage());
                }
            }
        %>
    </table>
</body>
</html>