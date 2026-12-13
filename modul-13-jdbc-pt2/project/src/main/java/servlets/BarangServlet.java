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
            String menu = request.getParameter("m");
            String id = request.getParameter("id");
            String nama = request.getParameter("nama");

            // Validasi ketat agar tidak ada data null
            if (menu != null) {
                if (menu.equals("upd")) {
                    if (id != null && nama != null && !nama.trim().isEmpty()) {
                        db.runQuery("UPDATE barang SET nama = '" + nama + "' WHERE id_barang = '" + id + "'");
                    }
                } else if (menu.equals("del")) {
                    if (id != null) {
                        db.runQuery("DELETE FROM barang WHERE id_barang = '" + id + "'");
                    }
                } else if (menu.equals("ins")) {
                    if (nama != null && !nama.trim().isEmpty()) {
                        db.runQuery("INSERT INTO barang (nama) VALUES ('" + nama + "')");
                    }
                }
            }
            db.disconnect();
        }

        response.sendRedirect("guided/daftarbarang.jsp");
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