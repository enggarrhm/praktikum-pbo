<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Daftar Barang</title>
    </head>
    <body>
        <h2>Daftar Barang dari Database</h2>
        <table border="1">
            <tr>
                <th>ID</th>
                <th>Nama</th>
            </tr>
            <%
                JDBC db = new JDBC();
                if (db.isConnected) {
                    ResultSet rs = db.getData("select * from barang");
                    while (rs.next()) {
                        out.print("<tr>");
                        // Di modul tertulis rs.getInt("id"), tapi di database namanya "id_barang"
                        out.print("<td>" + rs.getInt("id_barang") + "</td>"); 
                        out.print("<td>" + rs.getString("nama") + "</td>");
                        out.print("</tr>");
                    }
                    db.disconnect();
                } else {
                    out.print("<tr><td colspan='2'>" + db.message + "</td></tr>");
                }
            %>
        </table>
        <br>
        <a href="tambahbarang.jsp">Tambah Barang Baru</a>
    </body>
</html>