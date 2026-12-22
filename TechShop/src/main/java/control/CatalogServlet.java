package control;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.Product;
import model.ProductDAO;

@WebServlet("/catalog")
public class CatalogServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            ProductDAO dao = new ProductDAO();
            List<Product> products = dao.getAllProducts();
            List<String> categories = dao.getAllCategories();
            
            request.setAttribute("productList", products);
            request.setAttribute("categoryList", categories);
            request.getRequestDispatcher("/jsp/catalog.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(500, "Errore nel caricamento del catalogo: " + e.getMessage());
        }
    }
}