<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Barang</title>
    </head>
    <body>
        <h2>Form Edit Barang</h2>
        <%
            String id = "";
            String nama = "";
            JDBC db = new JDBC();

            if (db.isConnected) {
                id = request.getParameter("id");
                if (id != null && !id.isEmpty()) {
                    ResultSet rs = db.getData("SELECT * FROM barang WHERE id_barang = '" + id + "'");
                    if (rs != null && rs.next()) {
                        nama = rs.getString("nama");
                    }
                }
                db.disconnect();
            } else {
                out.print("<p>" + db.message + "</p>");
            }
        %>

        <form method="post" action="../BarangServlet">
            <input type="hidden" name="m" value="upd">
            <input type="hidden" name="id" value="<%= id %>">
            
            Nama Barang: <input type="text" name="nama" value="<%=nama%>" maxlength="20" required /><br /><br />
            <input type="submit" value="Edit" />
        </form>
        <br />
        <a href="daftarbarang.jsp">&larr; Kembali ke Daftar Barang</a>
    </body>
</html>