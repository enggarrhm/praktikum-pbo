<%@page import="classes.JDBC, java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Daftar Eksperimen</title>
        <style>
            table { border-collapse: collapse; width: 100%; }
            th, td { border: 1px solid black; padding: 8px; text-align: left; }
            .stat-box { background-color: #f0f0f0; padding: 10px; margin-bottom: 20px; }
        </style>
    </head>
    <body>
        <h2>Daftar Eksperimen</h2>
        <a href="tambaheksperimen.jsp">+ Tambah Eksperimen</a>
        <br/><br/>

        <%
            JDBC db = new JDBC();
            if (db.isConnected) {
            
                ResultSet rsStat = db.getData("SELECT COUNT(*) as total, AVG(akurasi) as rata_rata, MAX(akurasi) as tertinggi FROM eksperimen");
                if (rsStat != null && rsStat.next()) {
        %>
                    <div class="stat-box">
                        <strong>Ringkasan Statistik:</strong><br/>
                        Total Eksperimen: <%= rsStat.getInt("total") %> <br/>
                        Rata-rata Akurasi: <%= String.format("%.2f", rsStat.getDouble("rata_rata")) %>% <br/>
                        Akurasi Tertinggi: <%= rsStat.getDouble("tertinggi") %> %
                    </div>
        <%
                }

                ResultSet rs = db.getData("SELECT * FROM eksperimen");
        %>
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
                        while (rs != null && rs.next()) {
                            int id = rs.getInt("id");
                            double akurasi = rs.getDouble("akurasi");
                            // Logika Status (Sesuai Soal: >= 80 Baik, selain itu Perlu Ditingkatkan)
                            String status = (akurasi >= 80.0) ? "Baik" : "Perlu Ditingkatkan";
                    %>
                    <tr>
                        <td><%= id %></td>
                        <td><%= rs.getString("nama_model") %></td>
                        <td><%= rs.getString("algoritma") %></td>
                        <td><%= akurasi %></td>
                        <td><%= status %></td>
                        <td>
                            <a href="editeksperimen.jsp?id=<%= id %>">Update</a>
                        </td>
                    </tr>
                    <%
                        }
                        db.disconnect();
                    %>
                </table>
        <%
            } else {
                out.print("<p>Koneksi Database Gagal: " + db.message + "</p>");
            }
        %>
    </body>
</html>