<%@ page import="java.sql.*" %>
<%
    // Setup driver MySQL dan URL Database
    String driver = "com.mysql.cj.jdbc.Driver"; // Gunakan "com.mysql.jdbc.Driver" jika pakai MySQL Connector versi lama (v5.x)
    String url = "jdbc:mysql://localhost:3306/sesi4_pbol"; 
    String username = "root";
    String password = ""; // Kosongkan jika pakai XAMPP default, isi jika ada password root-nya

    Connection conn = null;
    try {
        // Memanggil driver JDBC
        Class.forName(driver);
        // Membuat koneksi ke database
        conn = DriverManager.getConnection(url, username, password);
    } catch (ClassNotFoundException e) {
        out.print("Driver tidak ditemukan: " + e.getMessage());
    } catch (SQLException e) {
        out.print("Koneksi Gagal: " + e.getMessage());
    }
%>