<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Form Data Pelanggan</title>
    <link rel="stylesheet" type="text/css" href="../asset/style.css">
</head>
<body>
    <h2>Tambah Data Pelanggan</h2>
    <form action="prosesInputData.jsp" method="POST">
        <table>
            <tr>
                <td>ID Pelanggan</td>
                <td><input type="text" name="id_pelanggan" required></td>
            </tr>
            <tr>
                <td>Nama Pelanggan</td>
                <td><input type="text" name="nama" required></td>
            </tr>
            <tr>
                <td>Alamat</td>
                <td><textarea name="alamat" required></textarea></td>
            </tr>
            <tr>
                <td>No. HP</td>
                <td><input type="text" name="nohp" required></td>
            </tr>
            <tr>
                <td></td>
                <td>
                    <button type="submit">Simpan</button>
                    <a href="tampilDataPelanggan.jsp">Lihat Data</a>
                </td>
            </tr>
        </table>
    </form>
</body>
</html>