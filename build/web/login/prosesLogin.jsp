<%@ page import="java.sql.*" %>
<%@ include file="../db/koneksi.jsp" %>
<%
    String user = request.getParameter("username");
    String pass = request.getParameter("password");

    if (conn != null) {
        try {
            String sql = "SELECT * FROM users WHERE username=? AND password=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, user);
            ps.setString(2, pass);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                session.setAttribute("user", user);
                response.sendRedirect("../Home/tampilDataPelanggan.jsp");
            } else {
                out.println("<script>alert('Username/Password salah!'); window.location='login.jsp';</script>");
            }
        } catch (SQLException e) {
            out.println("Error: " + e.getMessage());
        }
    }
%>