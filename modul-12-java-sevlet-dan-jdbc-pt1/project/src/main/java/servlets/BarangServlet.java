package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet(name = "BarangServlet", urlPatterns = {"/BarangServlet"})

public class BarangServlet extends HttpServlet {
        protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");

        JDBC db = new JDBC();
        if (db.isConnected) {
            // Mengambil parameter 'm' (menu) dari URL
            String menu = request.getParameter("m");
            
            if ("upd".equals(menu)) {
                // Logika Update
                String id = request.getParameter("id");
                String nama = request.getParameter("nama");
                db.runQuery("update barang set nama = '" + nama + "' where id_barang = '" + id + "'");
            } else if ("del".equals(menu)) {
                // Logika Delete
                String id = request.getParameter("id");
                db.runQuery("delete from barang where id_barang = '" + id + "'");
            } else {
                // Logika Insert (bawaan Modul 12)
                String nama = request.getParameter("nama");
                db.runQuery("insert into barang (nama) values ('" + nama + "')");
            }
            db.disconnect();
        }

        // Kembali ke halaman daftar barang setelah selesai
        response.sendRedirect("daftarbarang.jsp");
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }
}