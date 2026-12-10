package servlets;

import classes.JDBC;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "EksperimenServlet", urlPatterns = {"/EksperimenServlet"})
public class EksperimenServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        JDBC db = new JDBC();
        if (db.isConnected) {
            String menu = request.getParameter("m");
            
            String namaModel = request.getParameter("nama_model");
            String algoritma = request.getParameter("algoritma");
            String akurasi = request.getParameter("akurasi");

            if ("upd".equals(menu)) {
                String id = request.getParameter("id");
                // Update data
                db.runQuery("update eksperimen set nama_model = '" + namaModel + "', "
                        + "algoritma = '" + algoritma + "', akurasi = " + akurasi + " "
                        + "where id = " + id);
            } else {
                // Tambah data
                db.runQuery("insert into eksperimen (nama_model, algoritma, akurasi) values "
                        + "('" + namaModel + "', '" + algoritma + "', " + akurasi + ")");
            }
            db.disconnect();
        }
        
        response.sendRedirect("daftareksperimen.jsp");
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
}