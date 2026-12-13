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
        response.setContentType("text/html;charset=UTF-8");

        JDBC db = new JDBC();
        if (db.isConnected) {
            String menu = request.getParameter("m");
            String id = request.getParameter("id");
            String nama = request.getParameter("nama_model");
            String algoritma = request.getParameter("algoritma");
            String akurasi = request.getParameter("akurasi");

            if (menu != null) {
                if (menu.equals("ins")) {
                    if (nama != null && algoritma != null && akurasi != null) {
                        String query = "INSERT INTO eksperimen (nama_model, algoritma, akurasi) VALUES ('" + nama + "', '" + algoritma + "', " + akurasi + ")";
                        db.runQuery(query);
                    }
                } else if (menu.equals("upd")) {
                    if (id != null && nama != null && algoritma != null && akurasi != null) {
                        String query = "UPDATE eksperimen SET nama_model = '" + nama + "', algoritma = '" + algoritma + "', akurasi = " + akurasi + " WHERE id = " + id;
                        db.runQuery(query);
                    }
                }
            }
            db.disconnect();
        }
        response.sendRedirect("unguided/daftareksperimen.jsp");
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