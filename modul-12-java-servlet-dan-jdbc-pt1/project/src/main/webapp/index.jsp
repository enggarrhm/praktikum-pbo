<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Praktikum Servlet</title>
    </head>
    <body>
        <h2>Form Input Data</h2>
        <form method="get" action="PrakServlet">
            NIM: <input type="text" name="nim" /> <br />
            Nama: <input type="text" name="nama" /> <br />
            <input type="submit" value="Kirim" />
        </form>
        
        <hr />
        <h3>Hasil dari Servlet:</h3>
        <% 
            if(request.getAttribute("nim") != null) {
                out.print(request.getAttribute("nim") + "<br />");
                out.print(request.getAttribute("nama") + "<br />");
            }
        %>
    </body>
</html>