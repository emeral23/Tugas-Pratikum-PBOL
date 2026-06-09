<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Register Akun Baru</title>
    <link rel="stylesheet" type="text/css" href="../asset/style.css">
</head>
<body>
    <h2>Register Akun</h2>
    <form action="prosesRegister.jsp" method="POST">
        <table>
            <tr>
                <td><label>Username</label></td>
            </tr>
            <tr>
                <td><input type="text" name="username" placeholder="Masukkan username baru" required></td>
            </tr>
            <tr>
                <td><label>Password</label></td>
            </tr>
            <tr>
                <td><input type="password" name="password" placeholder="Masukkan password" required></td>
            </tr>
            <tr>
                <td><label>Konfirmasi Password</label></td>
            </tr>
            <tr>
                <td><input type="password" name="konfirmasi_password" placeholder="Ulangi password" required></td>
            </tr>
            <tr>
                <td><label>Alamat</label></td>
            </tr>
            <tr>
                <td><textarea name="alamat" placeholder="Masukkan alamat lengkap" required></textarea></td>
            </tr>
            <tr>
                <td><label>No. HP</label></td>
            </tr>
            <tr>
                <td><input type="text" name="nohp" placeholder="Masukkan nomor handphone" required></td>
            </tr>
            <tr>
                <td>
                    <button type="submit">Daftar Sekarang</button>
                </td>
            </tr>
        </table>
        <br>
        <p style="text-align: center; font-size: 14px;">
            Sudah punya akun? <a href="login.jsp">Login di sini</a>
        </p>
    </form>
</body>
</html>