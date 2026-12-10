<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Daftar Barang</title>
        <style>
            table { border-collapse: collapse; width: 60%; margin-top: 10px; }
            th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
            th { background-color: #f4f4f4; }
        </style>
    </head>
    <body>
        <h2>Daftar Barang</h2>
        
        <table>
            <tr>
                <th>ID</th>
                <th>Nama</th>
                <th>Aksi</th>
            </tr>
            <%
                JDBC db = new JDBC();
                if (db.isConnected) {
                    ResultSet rs = db.getData("select * from barang");
                    boolean adaData = false;
                    
                    while (rs != null && rs.next()) {
                        adaData = true;
                        int idBarang = rs.getInt("id_barang");
                        String nama = rs.getString("nama");
            %>
                        <!-- Bagian ini murni HTML, jadi tidak akan ada error di editor -->
                        <tr>
                            <td><%= idBarang %></td>
                            <td><%= nama %></td>
                            <td>
                                <a href="BarangServlet?m=del&id=<%= idBarang %>" 
                                   onclick="return confirm('Yakin ingin menghapus data ini?')">Delete</a>
                                &nbsp;|&nbsp;
                                <a href="editbarang.jsp?id=<%= idBarang %>">Update</a>
                            </td>
                        </tr>
            <%
                    }
                    
                    if (!adaData) {
                        out.print("<tr><td colspan='3' style='text-align:center;'>Belum ada data barang.</td></tr>");
                    }
                    db.disconnect();
                } else {
                    out.print("<tr><td colspan='3'>Gagal terhubung: " + db.message + "</td></tr>");
                }
            %>
        </table>
        <br>
        <a href="tambahbarang.jsp">Tambah Barang Baru</a>
    </body>
</html>