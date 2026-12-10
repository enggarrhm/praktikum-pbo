<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Eksperimen</title>
    </head>
    <body>
        <h2>Edit Eksperimen</h2>
        <%
            String id = request.getParameter("id");
            String namaModel = "";
            String algoritma = "";
            String akurasi = "";
            
            if (id != null) {
                JDBC db = new JDBC();
                if (db.isConnected) {
                    ResultSet rs = db.getData("select * from eksperimen where id = " + id);
                    if (rs != null && rs.next()) {
                        namaModel = rs.getString("nama_model");
                        algoritma = rs.getString("algoritma");
                        akurasi = rs.getString("akurasi");
                    }
                    db.disconnect();
                }
            }
        %>
        
        <!-- PERUBAHAN: Action tanpa ../ -->
        <form method="post" action="EksperimenServlet">
            <input type="hidden" name="m" value="upd" />
            <input type="hidden" name="id" value="<%= id %>" />
            
            <label>Nama Model:</label><br>
            <input type="text" name="nama_model" value="<%= namaModel %>" required><br><br>
            
            <label>Algoritma:</label><br>
            <input type="text" name="algoritma" value="<%= algoritma %>" required><br><br>
            
            <label>Akurasi (%):</label><br>
            <input type="number" step="0.01" name="akurasi" value="<%= akurasi %>" required><br><br>
            
            <input type="submit" value="Update">
        </form>
        <br>
        <a href="daftareksperimen.jsp">&larr; Kembali</a>
    </body>
</html>