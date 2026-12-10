<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Daftar Eksperimen</title>
        <style>
            table { border-collapse: collapse; width: 80%; margin-top: 10px; }
            th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
            th { background-color: #f4f4f4; }
            .stat-box { background: #eef; padding: 10px; margin-bottom: 15px; border-radius: 5px; }
        </style>
    </head>
    <body>
        <h2>Daftar Eksperimen Model</h2>
        
        <%
            JDBC db = new JDBC();
            if (db.isConnected) {
                ResultSet rsStat = db.getData("SELECT COUNT(*) as total, AVG(akurasi) as rata2, MAX(akurasi) as tertinggi FROM eksperimen");
                if (rsStat != null && rsStat.next()) {
                    int total = rsStat.getInt("total");
                    double rata2 = rsStat.getDouble("rata2");
                    double tertinggi = rsStat.getDouble("tertinggi");
                    String formatRata2 = (total > 0) ? String.format("%.2f", rata2) : "0.00";
        %>
            <div class="stat-box">
                <strong>Ringkasan Statistik:</strong><br>
                Total Eksperimen: <%= total %> <br>
                Rata-rata Akurasi: <%= formatRata2 %>% <br>
                Akurasi Tertinggi: <%= tertinggi %>%
            </div>
        <%
                }
        %>
        
        <a href="tambaheksperimen.jsp">+ Tambah Eksperimen</a>
        
        <table>
            <tr>
                <th>ID</th>
                <th>Nama Model</th>
                <th>Algoritma</th>
                <th>Akurasi (%)</th>
                <th>Status</th>
                <th>Aksi</th>
            </tr>
        <%
                ResultSet rs = db.getData("select * from eksperimen");
                while (rs != null && rs.next()) {
                    int id = rs.getInt("id");
                    String namaModel = rs.getString("nama_model");
                    String algoritma = rs.getString("algoritma");
                    double akurasi = rs.getDouble("akurasi");
                    String status = (akurasi >= 80) ? "Baik" : "Perlu Ditingkatkan";
        %>
            <tr>
                <td><%= id %></td>
                <td><%= namaModel %></td>
                <td><%= algoritma %></td>
                <td><%= akurasi %></td>
                <td><%= status %></td>
                <td>
                    <a href="editeksperimen.jsp?id=<%= id %>">Update</a>
                </td>
            </tr>
        <%
                }
                db.disconnect();
            } else {
                out.print("<p style='color:red;'>" + db.message + "</p>");
            }
        %>
        </table>
    </body>
</html>