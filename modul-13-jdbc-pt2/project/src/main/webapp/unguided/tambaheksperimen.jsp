<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Tambah Eksperimen</title>
    </head>
    <body>
        <h2>Form Tambah Eksperimen</h2>
        <form method="post" action="../EksperimenServlet?m=ins">
            Nama Model: <input type="text" name="nama_model" required /><br/><br/>
            Algoritma: <input type="text" name="algoritma" required /><br/><br/>
            Akurasi (%): <input type="number" step="0.1" name="akurasi" required /><br/><br/>
            <input type="submit" value="Simpan" />
        </form>
        <br/>
        <a href="daftareksperimen.jsp">&larr; Kembali ke Daftar</a>
    </body>
</html>