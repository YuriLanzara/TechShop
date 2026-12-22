package control;

import java.io.IOException;
import java.sql.Connection;
import java.sql.SQLException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.DBConnection;

@WebServlet("/testdb")
public class TestDB extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.setContentType("text/html");
        
        try (Connection conn = DBConnection.getConnection()) {
            response.getWriter().println("<h1 style='color:green;'>✅ Connessione al DB riuscita!</h1>");
            response.getWriter().println("<p>Database: " + conn.getMetaData().getURL() + "</p>");
            response.getWriter().println("<p>Driver: " + conn.getMetaData().getDriverName() + "</p>");
            response.getWriter().println("<p>Versione MySQL: " + conn.getMetaData().getDatabaseProductVersion() + "</p>");
        } catch (SQLException e) {
            response.getWriter().println("<h1 style='color:red;'>❌ Errore di connessione!</h1>");
            response.getWriter().println("<pre>" + e.getMessage() + "</pre>");
            e.printStackTrace();
        } catch (Exception e) {
            response.getWriter().println("<h1 style='color:red;'>❌ Errore generico!</h1>");
            response.getWriter().println("<pre>" + e.getMessage() + "</pre>");
            e.printStackTrace();
        }
    }
}