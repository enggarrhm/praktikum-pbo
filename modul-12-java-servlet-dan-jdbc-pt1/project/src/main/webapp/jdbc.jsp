<%@page import="classes.JDBC"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Test JDBC</title>
    </head>
    <body>
        <h2>Tes Koneksi Database</h2>
        <%
            JDBC db = new JDBC();
            if (db.isConnected) {
                out.print(db.message + "<br />");
            } else {
                out.print(db.message + "<br />");
            }
            
            // Test Insert
            db.runQuery("insert into barang (nama) values ('PC')");
            out.print(db.message + "<br />");
            
            // Tutup koneksi
            db.disconnect();
            out.print(db.message + "<br />");
        %>
    </body>
</html>