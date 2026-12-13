<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Eksperimen</title>
    </head>
    <body>
        <h2>Form Edit Eksperimen</h2>
        <%
            String id = request.getParameter("id");
            String nama = "";
            String algo = "";
            String akurasi = "";
            JDBC db = new JDBC();

            if (db.isConnected && id != null) {
                ResultSet rs = db.getData("SELECT * FROM eksperimen WHERE id = " + id);
                if (rs != null && rs.next()) {
                    nama = rs.getString("nama_model");
                    algo = rs.getString("algoritma");
                    akurasi = rs.getString("akurasi");
                }
                db.disconnect();
            }
        %>
        <form method="post" action="../EksperimenServlet?m=upd&id=<%= id %>">
            Nama Model: <input type="text" name="nama_model" value="<%= nama %>" required /><br/><br/>
            Algoritma: <input type="text" name="algoritma" value="<%= algo %>" required /><br/><br/>
            Akurasi (%): <input type="number" step="0.1" name="akurasi" value="<%= akurasi %>" required /><br/><br/>
            <input type="submit" value="Update" />
        </form>
        <br/>
        <a href="daftareksperimen.jsp">&larr; Kembali ke Daftar</a>
    </body>
</html>