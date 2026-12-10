<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Tambah Eksperimen</title>
    </head>
    <body>
        <h2>Tambah Eksperimen Baru</h2>
        <!-- PERUBAHAN: Action tanpa ../ -->
        <form method="post" action="EksperimenServlet">
            <label>Nama Model:</label><br>
            <input type="text" name="nama_model" required><br><br>
            
            <label>Algoritma:</label><br>
            <input type="text" name="algoritma" required><br><br>
            
            <label>Akurasi (%):</label><br>
            <input type="number" step="0.01" name="akurasi" required><br><br>
            
            <input type="submit" value="Simpan">
        </form>
        <br>
        <a href="daftareksperimen.jsp">&larr; Kembali</a>
    </body>
</html>