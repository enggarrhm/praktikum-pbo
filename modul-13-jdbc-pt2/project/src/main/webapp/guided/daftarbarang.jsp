<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Daftar Barang</title>
    </head>
    <body>
        <h2>Daftar Barang</h2>
        <p><a href="tambahbarang.jsp">+ Tambah Barang Baru</a></p>

        <table border="1" cellpadding="6" cellspacing="0">
            <tr>
                <th>ID</th>
                <th>Nama</th>
                <th>Aksi</th>
            </tr>
            <%
                JDBC db = new JDBC();
                if (db.isConnected) {
                    ResultSet rs = db.getData("SELECT * FROM barang");
                    while (rs != null && rs.next()) {
                        int idBarang = rs.getInt("id_barang");
            %>
                        <tr>
                            <td><%= idBarang %></td>
                            <td><%= rs.getString("nama") %></td>
                            <td>
                          
                                <form action="../BarangServlet" method="post" style="display:inline;" onsubmit="return confirm('Yakin ingin menghapus data ini?');">
                                    <input type="hidden" name="m" value="del">
                                    <input type="hidden" name="id" value="<%= idBarang %>">
                                    <button type="submit" style="background:none; border:none; color:blue; text-decoration:underline; cursor:pointer; padding:0;">Delete</button>
                                </form>
                                &nbsp;|&nbsp;
                
                                <a href="editbarang.jsp?id=<%= idBarang %>">Update</a>
                            </td>
                        </tr>
            <%
                    }
                    db.disconnect();
                } else {
            %>
                    <tr>
                        <td colspan="3"><%= db.message %></td>
                    </tr>
            <%
                }
            %>
        </table>
    </body>
</html>