<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Tambah Barang</title>
    </head>
    <body>
        <h2>Form Tambah Barang</h2>
        <form method="post" action="BarangServlet">
            Nama Barang: <input type="text" name="nama" /><br />
            <input type="submit" value="Tambah" />
        </form>
    </body>
</html>