<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login Sistem</title>
    <link rel="stylesheet" type="text/css" href="../asset/style.css">
</head>
<body>
    <h2>Login</h2>
    <form action="prosesLogin.jsp" method="POST">
        <table>
            <tr>
                <td><label>Username</label></td>
            </tr>
            <tr>
                <td><input type="text" name="username" placeholder="Masukkan username" required></td>
            </tr>
            <tr>
                <td><label>Password</label></td>
            </tr>
            <tr>
                <td><input type="password" name="password" placeholder="Masukkan password" required></td>
            </tr>
            <tr>
                <td><button type="submit">Login</button></td>
            </tr>
        </table>
        <br>
        <p style="text-align: center; font-size: 14px;">
            Belum punya akun? <a href="register.jsp">Register di sini</a>
        </p>
    </form>
</body>
</html>